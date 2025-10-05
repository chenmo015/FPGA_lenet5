`default_nettype none
module dense_control (
        clk,
        rst_n,
        en,
        sram_cnn2_rd,
        sram_cnn2_rdaddr,
        sram_weight_rd,
        sram_weight_rdaddr,
        pe_array_sel,
        sram_bias_rd,
        sram_bias_rdaddr,
        sram_dense1_wr,
        sram_dense1_wraddr,
        sram_dense1_rd,
        sram_dense1_rdaddr,
        mux21_dense_sel,
        finish
    );
    input wire clk;
    input wire rst_n;
    input wire en;
    output reg sram_cnn2_rd;
    output reg [7:0] sram_cnn2_rdaddr;
    output reg sram_weight_rd;
    output reg [9:0] sram_weight_rdaddr;
    output reg pe_array_sel;
    output reg sram_bias_rd;
    output reg [1:0] sram_bias_rdaddr;
    output reg sram_dense1_wr;
    output reg sram_dense1_wraddr;
    output reg sram_dense1_rd;
    output reg [3:0]sram_dense1_rdaddr;
    output reg mux21_dense_sel;
    output reg finish;

    reg [8:0] data_cnt;//取算存问题这里迫不得已多一位以至于后面必须截位处理

    reg [3:0] state;
    localparam IDLE = 4'd0;                     //空闲状态

    localparam D1_PREPARE = 4'd1;               //D1准备状态
    localparam D1_CALCULATE = 4'd2;             //D1计算
    localparam D1_FINISH = 4'd3;                //D1结束

    localparam D2_PREPARE = 4'd4;               //D2准备
    localparam D2_CALCULATE = 4'd5;             //D2计算
    localparam D2_FINISH = 4'd6;                //D2结束

    ///MARK:状态切换 data_cnt计数器 data_cnt就是D1层和D2层的权重/输入地址偏移
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state    <= IDLE;
            data_cnt <= 0;
            finish<=0;
        end
        else begin
            case (state)
                IDLE: begin
                    finish<=0;
                    data_cnt <= 0;
                    if (en) begin
                        state <= D1_PREPARE;
                    end
                    else begin
                        state <= IDLE;
                    end
                end
                D1_PREPARE: begin
                    finish<=0;
                    state    <= D1_CALCULATE;
                    data_cnt <= data_cnt + 1;
                end
                D1_CALCULATE: begin
                    finish<=0;
                    if (data_cnt < 256) begin//这里曾经有个bug，因为取算存问题CALCULATE必须为256个周期
                        data_cnt <= data_cnt + 1;
                        state    <= D1_CALCULATE;
                    end
                    else begin
                        data_cnt <= 0;
                        state    <= D1_FINISH;
                    end
                end
                D1_FINISH: begin
                    finish<=0;
                    data_cnt <= 0;
                    state    <= D2_PREPARE;
                end
                D2_PREPARE: begin
                    finish<=0;
                    state    <= D2_CALCULATE;
                    data_cnt <= data_cnt + 1;
                end
                D2_CALCULATE: begin
                    if (data_cnt < 16) begin
                        data_cnt <= data_cnt + 1;
                        state    <= D2_CALCULATE;
                        finish<=0;
                    end
                    else begin
                        data_cnt <= 0;
                        state    <= D2_FINISH;
                        finish<=1;
                    end
                end
                D2_FINISH: begin
                    finish<=0;
                    data_cnt <= 0;
                    state    <= IDLE;
                end
                default: begin
                    finish<=0;
                    data_cnt <= 0;
                    state <= IDLE;
                end
            endcase
        end
    end


    ///MARK:sram_cnn2读控制
    always @(*) begin
        case (state)
            IDLE: begin
                sram_cnn2_rd     = 0;
                sram_cnn2_rdaddr = 0;
            end
            D1_PREPARE: begin
                sram_cnn2_rd     = 1;
                sram_cnn2_rdaddr = data_cnt[7:0];//保证位宽一致     输入地址直接就是data_cnt
            end
            D1_CALCULATE: begin
                sram_cnn2_rd     = 1;
                sram_cnn2_rdaddr = data_cnt[7:0];
            end
            D1_FINISH: begin
                sram_cnn2_rd     = 0;
                sram_cnn2_rdaddr = 0;
            end
            default: begin
                sram_cnn2_rd     = 0;
                sram_cnn2_rdaddr = 0;
            end
        endcase
    end

    ///MARK:sram_weight控制
    always @(*) begin
        case (state)
            IDLE: begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            D1_PREPARE: begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = data_cnt[7:0];             //输入权重偏移地址直接就是data_cnt  只是偏移地址，在顶层模块还要加上425
            end
            D1_CALCULATE: begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = data_cnt[7:0];
            end
            D1_FINISH: begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            D2_PREPARE: begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 256 + data_cnt[3:0];       //D2层输入权重偏移地址，因为D1层需要256*16个，所以加上256
            end
            D2_CALCULATE: begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 256 + data_cnt[3:0];
            end
            D2_FINISH: begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            default: begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
        endcase
    end

    ///MARK:sram_bias控制
    always @(*) begin
        case (state)
            IDLE: begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
            D1_PREPARE: begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 0;                   //输入偏置偏移地址，D1层为0，D2层为1，一样的，这只是偏移地址，在顶层模块还有加上2
            end
            D2_PREPARE: begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 1;
            end
            default: begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
        endcase
    end
    ///MARK:pe_array_sel控制
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pe_array_sel <= 0;
        end
        else begin
            case (state)
                IDLE: begin
                    pe_array_sel <= 0;
                end
                D1_PREPARE: begin
                    pe_array_sel <= 1;                  //在全连接层，偏置只需要加1次就够了，所以只在准备状态的1个周期内pe_array_sel=1
                end
                D2_PREPARE: begin
                    pe_array_sel <= 1;
                end
                default: begin
                    pe_array_sel <= 0;
                end
            endcase
        end
    end

    ///MARK:sram_dense1写控制
    always @(*) begin
        case (state)
            D1_FINISH: begin
                sram_dense1_wr     = 1;                 //D1计算完成后经过RElu就往sram_dense1里写，只需要写入16个，所以地址只需要为0
                sram_dense1_wraddr = 0;
            end
            default: begin
                sram_dense1_wr     = 0;
                sram_dense1_wraddr = 0;
            end
        endcase
    end

    ///MARK:sram_dense1读控制
    always @(*) begin
        case (state)
            IDLE: begin
                sram_dense1_rd     = 0;
                sram_dense1_rdaddr = 0;
            end
            D2_PREPARE: begin
                sram_dense1_rd     = 1;
                sram_dense1_rdaddr = data_cnt[3:0];
            end
            D2_CALCULATE: begin
                sram_dense1_rd     = 1;
                sram_dense1_rdaddr = data_cnt[3:0];
            end
            D2_FINISH: begin
                sram_dense1_rd     = 0;
                sram_dense1_rdaddr = 0;
            end
            default: begin
                sram_dense1_rd     = 0;
                sram_dense1_rdaddr = 0;
            end
        endcase
    end

    ///MARK:mux21_dense_sel控制
    always @(*) begin
        case (state)
            IDLE: begin
                mux21_dense_sel=0;
            end
            D1_PREPARE: begin
                mux21_dense_sel=0;
            end
            D1_CALCULATE: begin
                mux21_dense_sel=0;
            end
            D1_FINISH: begin
                mux21_dense_sel=0;
            end
            D2_PREPARE: begin
                mux21_dense_sel=1;
            end
            D2_CALCULATE: begin
                mux21_dense_sel=1;
            end
            D2_FINISH: begin
                mux21_dense_sel=1;
            end
            default: begin
                mux21_dense_sel=0;
            end
        endcase
    end

endmodule  //dense_control_test
