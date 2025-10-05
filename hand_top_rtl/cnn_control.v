//整体控制调度
`default_nettype none
module cnn_control (
        clk,
        rst_n,
        en,
        pooling_data_valid,
        sram_din_rd,
        sram_din_rdaddr,
        sram_weight_rd,
        sram_weight_rdaddr,
        pe_array_sel,
        sram_bias_rd,
        sram_bias_rdaddr,
        pooling_array_en,
        rule_data_en,
        sram_cnn1_wr,
        sram_cnn1_wraddr,
        sram_cnn1_rd,
        sram_cnn1_rdaddr,
        mux21_cnn_sel,
        sram_cnn2_wr,
        sram_cnn2_wraddr,
        finish
        // state
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    input wire pooling_data_valid;
    output reg sram_din_rd;
    output reg [9:0] sram_din_rdaddr;
    output reg sram_weight_rd;
    output reg [9:0] sram_weight_rdaddr;
    output reg pe_array_sel;
    output reg sram_bias_rd;
    output reg [1:0] sram_bias_rdaddr;
    output reg pooling_array_en;
    output reg rule_data_en;
    output reg sram_cnn1_wr;
    output reg [$clog2(12*12)-1 : 0] sram_cnn1_wraddr;
    output reg sram_cnn1_rd;
    output reg [$clog2(12*12*16):0] sram_cnn1_rdaddr;
    output reg mux21_cnn_sel;
    output reg sram_cnn2_wr;
    output reg [3:0] sram_cnn2_wraddr;
    output reg finish;


    //状态机
    reg [3:0] state;
    localparam IDLE = 4'b0000;                  //空闲状态
    localparam FIRST_PREPAER = 4'b0001;         //cnn1准备
    localparam FIRST_CALCULATE = 4'b0010;       //cnn1计算
    localparam FIRST_FINISH = 4'b0011;          //cnn1计算完成
    localparam SECOND_PREPAER = 4'b0100;        //cnn2准备
    localparam SECOND_CALCULATE = 4'b0101;      //cnn2计算
    localparam SECOND_FINISH = 4'b0110;         //cnn2计算完成


    reg counter_en;
    reg [4:0] counter_channels_set;
    reg [4:0] target_height_width;
    wire [$clog2(5*5*16)-1:0] weight_addr_offset;
    wire [$clog2(12*12*16)-1:0] picture_addr_offset;
    wire period_finish;
    wire counter_finish;



    cnn_counter cnn_counter_inst (
                    .clk(clk),
                    .rst_n(rst_n),
                    .en(counter_en),
                    .in_channels(counter_channels_set),
                    .target_height_width(target_height_width),
                    .weight_addr_offset(weight_addr_offset),
                    .picture_addr_offset(picture_addr_offset),
                    .period_finish(period_finish),
                    .finish(counter_finish)
                );

    reg period_finish_1st;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            period_finish_1st <= 0;
        end
        else begin
            period_finish_1st <= period_finish;
        end
    end


    reg counter_finish_1st;  //延迟一个周期
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter_finish_1st <= 0;
        end
        else begin
            counter_finish_1st <= counter_finish;
        end
    end
    //状态切换
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
        end
        else begin
            case (state)
                IDLE: begin
                    if (en) begin
                        state <= FIRST_PREPAER;
                    end
                    else begin
                        state <= IDLE;
                    end
                end
                FIRST_PREPAER: begin
                    state <= FIRST_CALCULATE;
                end
                FIRST_CALCULATE: begin
                    if (counter_finish_1st) begin
                        state <= FIRST_FINISH;
                    end
                    else begin
                        state <= FIRST_CALCULATE;
                    end
                end
                FIRST_FINISH: begin
                    state <= SECOND_PREPAER;
                end
                SECOND_PREPAER: begin
                    state <= SECOND_CALCULATE;
                end
                SECOND_CALCULATE: begin
                    if (counter_finish_1st) begin
                        state <= SECOND_FINISH;
                    end
                    else begin
                        state <= SECOND_CALCULATE;
                    end
                end
                SECOND_FINISH: begin
                    state <= IDLE;
                end
                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end


    //finish
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            finish <= 0;
        end
        else
        begin
            case (state)
                SECOND_FINISH:
                begin
                    finish <= 1;
                end
                default:
                begin
                    finish <= 0;
                end
            endcase
        end
    end

    ///counter控制逻辑
    always @(*) begin
        case (state)
            IDLE: begin
                counter_en          = 0;
                target_height_width = 0;
                counter_channels_set  = 0;
            end
            FIRST_PREPAER: begin
                counter_en          = 1;
                target_height_width = 12;
                counter_channels_set  = 1;
            end
            FIRST_CALCULATE: begin
                counter_en          = 1;
                target_height_width = 12;
                counter_channels_set  = 1;
            end
            FIRST_FINISH: begin
                counter_en          = 0;
                target_height_width = 0;
                counter_channels_set  = 0;
            end
            SECOND_PREPAER: begin
                counter_en          = 1;
                target_height_width = 4;
                counter_channels_set  = 16;
            end
            SECOND_CALCULATE: begin
                counter_en          = 1;
                target_height_width = 4;
                counter_channels_set  = 16;
            end
            SECOND_FINISH: begin
                counter_en          = 0;
                target_height_width = 0;
                counter_channels_set  = 0;
            end
            default: begin
                counter_en          = 0;
                target_height_width = 0;
                counter_channels_set  = 0;
            end
        endcase
    end

    //pe_array输出控制逻辑
    //特殊原因使用了时序逻辑控制
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pe_array_sel <= 0;
        end
        else begin
            case (state)
                IDLE: begin
                    pe_array_sel <= 0;
                end
                FIRST_PREPAER: begin
                    pe_array_sel <= 1;
                end
                FIRST_CALCULATE: begin
                    if (period_finish_1st) begin
                        pe_array_sel <= 1;
                    end
                    else begin
                        pe_array_sel <= 0;
                    end
                end
                FIRST_FINISH: begin
                    pe_array_sel <= pe_array_sel;  //这个状态是什么不重要
                end
                SECOND_PREPAER: begin
                    pe_array_sel <= 1;
                end
                SECOND_CALCULATE: begin
                    if (period_finish_1st) begin
                        pe_array_sel <= 1;
                    end
                    else begin
                        pe_array_sel <= 0;
                    end
                end
                SECOND_FINISH: begin
                    pe_array_sel <= pe_array_sel;  //这个状态是什么不重要
                end
                default: begin
                    pe_array_sel <= 0;
                end
            endcase
        end
    end

    //sram_weight读控制逻辑
    //因为计数器设计之初就是考虑的即使计算所以这里用了组合逻辑
    always @(*) begin
        case (state)
            IDLE: begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            FIRST_PREPAER: begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = weight_addr_offset;
            end
            FIRST_CALCULATE: begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = weight_addr_offset;
            end
            FIRST_FINISH: begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            SECOND_PREPAER: begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 25 + weight_addr_offset;           //之所以+25是因为25*16=400，cnn1需要的权重数量就是400个
            end
            SECOND_CALCULATE: begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 25 + weight_addr_offset;
            end
            SECOND_FINISH: begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            default: begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
        endcase
    end
    //sram_din读控制
    always @(*) begin
        case (state)
            IDLE: begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            FIRST_PREPAER: begin
                sram_din_rd     = 1;
                sram_din_rdaddr = picture_addr_offset;
            end
            FIRST_CALCULATE: begin
                sram_din_rd     = 1;
                sram_din_rdaddr = picture_addr_offset;
            end
            FIRST_FINISH: begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            SECOND_PREPAER: begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            SECOND_CALCULATE: begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            SECOND_FINISH: begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            default: begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
        endcase
    end
    ///sram_bias控制逻辑这里也用组合逻辑
    always @(*) begin
        case (state)
            IDLE: begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
            FIRST_PREPAER: begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 0;
            end
            FIRST_CALCULATE: begin
                sram_bias_rdaddr = 0;
                if (period_finish_1st) begin
                    sram_bias_rd = 1;
                end
                else begin
                    sram_bias_rd = 0;
                end
            end
            FIRST_FINISH: begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
            SECOND_PREPAER: begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 1;
            end
            SECOND_CALCULATE: begin
                sram_bias_rdaddr = 1;
                if (period_finish_1st) begin
                    sram_bias_rd = 1;
                end
                else begin
                    sram_bias_rd = 0;
                end
            end
            SECOND_FINISH: begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
            default: begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
        endcase
    end

    ///为pool_data数据使能控制rule_data_valid
    //注意这里使用了时序逻辑
    //主要是这个需要延迟
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pooling_array_en<=0;
            rule_data_en <= 0;
        end
        else begin
            case (state)
                IDLE: begin
                    pooling_array_en<=0;
                    rule_data_en <= 0;
                end
                FIRST_PREPAER: begin
                    pooling_array_en<=1;
                    rule_data_en <= 0;
                end
                FIRST_CALCULATE: begin
                    pooling_array_en<=1;
                    if (period_finish_1st) begin
                        rule_data_en <= 1;
                    end
                    else begin
                        rule_data_en <= 0;
                    end
                end
                FIRST_FINISH: begin
                    pooling_array_en<=0;
                    rule_data_en <= 0;
                end
                SECOND_PREPAER: begin
                    pooling_array_en<=1;
                    rule_data_en <= 0;
                end
                SECOND_CALCULATE: begin
                    pooling_array_en<=1;
                    if (period_finish_1st) begin
                        rule_data_en <= 1;
                    end
                    else begin
                        rule_data_en <= 0;
                    end
                end
                SECOND_FINISH: begin
                    pooling_array_en<=0;
                    rule_data_en <= 0;
                end
                default: begin
                    rule_data_en <= 0;
                end
            endcase
        end
    end

    ///sram_cnn1写地址控制因为现在他的写用pooling来控制了
    //注意这里使用了时序逻辑
    //一方面是由于地址需要自增
    //另一方面是由于写使能由于时序控制会延时一个周期


    //sram_cnn1_wr控制
    // 因为组合逻辑更好理解所以使用了组合逻辑
    always @(*) begin
        case (state)
            IDLE: begin
                sram_cnn1_wr = 0;
            end
            FIRST_PREPAER: begin
                sram_cnn1_wr = pooling_data_valid;
            end
            FIRST_CALCULATE: begin
                sram_cnn1_wr = pooling_data_valid;
            end
            FIRST_FINISH: begin
                sram_cnn1_wr = pooling_data_valid;
            end
            default: begin
                sram_cnn1_wr = 0;
            end
        endcase
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sram_cnn1_wraddr <= 0;
        end
        else begin
            case (state)
                IDLE: begin
                    sram_cnn1_wraddr <= 0;
                end
                FIRST_PREPAER: begin
                    sram_cnn1_wraddr <= 0;
                end
                FIRST_CALCULATE: begin
                    if (pooling_data_valid) begin
                        sram_cnn1_wraddr <= sram_cnn1_wraddr + 1;
                    end
                    else begin
                        sram_cnn1_wraddr <= sram_cnn1_wraddr;
                    end
                end
                FIRST_FINISH: begin
                    sram_cnn1_wraddr <= 0;
                end
                default: begin
                    sram_cnn1_wraddr <= 0;
                end
            endcase
        end
    end


    //选择器控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                mux21_cnn_sel = 0;
            end
            FIRST_PREPAER:
            begin
                mux21_cnn_sel = 0;
            end
            FIRST_CALCULATE:
            begin
                mux21_cnn_sel = 0;
            end
            FIRST_FINISH:
            begin
                mux21_cnn_sel = 0;
            end
            SECOND_PREPAER:
            begin
                mux21_cnn_sel = 1;
            end
            SECOND_CALCULATE:
            begin
                mux21_cnn_sel = 1;
            end
            SECOND_FINISH:
            begin
                mux21_cnn_sel = 1;
            end
            default:
            begin
                mux21_cnn_sel = 0;
            end
        endcase
    end

    //sram_cnn1读控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_cnn1_rd     = 0;
                sram_cnn1_rdaddr = 0;
            end
            FIRST_PREPAER:
            begin
                sram_cnn1_rd     = 0;
                sram_cnn1_rdaddr = 0;
            end
            FIRST_CALCULATE:
            begin
                sram_cnn1_rd     = 0;
                sram_cnn1_rdaddr = 0;
            end
            FIRST_FINISH:
            begin
                sram_cnn1_rd     = 0;
                sram_cnn1_rdaddr = 0;
            end
            SECOND_PREPAER:
            begin
                sram_cnn1_rd     = 1;
                sram_cnn1_rdaddr = picture_addr_offset;
            end
            SECOND_CALCULATE:
            begin
                sram_cnn1_rd     = 1;
                sram_cnn1_rdaddr = picture_addr_offset;
            end
            SECOND_FINISH:
            begin
                sram_cnn1_rd     = 0;
                sram_cnn1_rdaddr = 0;
            end
            default:
            begin
                sram_cnn1_rd     = 0;
                sram_cnn1_rdaddr = 0;
            end
        endcase
    end


    // sram_cnn2写控制
    always @(*) begin
        case (state)
            IDLE: begin
                sram_cnn2_wr = 0;
            end
            SECOND_PREPAER: begin
                sram_cnn2_wr = pooling_data_valid;
            end
            SECOND_CALCULATE: begin
                sram_cnn2_wr = pooling_data_valid;
            end
            SECOND_FINISH: begin
                sram_cnn2_wr = pooling_data_valid;
            end
            default: begin
                sram_cnn2_wr = 0;
            end
        endcase
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sram_cnn2_wraddr <= 0;
        end
        else begin
            case (state)
                IDLE: begin
                    sram_cnn2_wraddr <= 0;
                end
                SECOND_PREPAER: begin
                    sram_cnn2_wraddr <= 0;
                end
                SECOND_CALCULATE: begin
                    if (pooling_data_valid) begin
                        sram_cnn2_wraddr <= sram_cnn2_wraddr + 1;
                    end
                    else begin
                        sram_cnn2_wraddr <= sram_cnn2_wraddr;
                    end
                end
                SECOND_FINISH: begin
                    sram_cnn2_wraddr <= 0;
                end
                default: begin
                    sram_cnn2_wraddr <= 0;
                end
            endcase
        end
    end
endmodule  //control
