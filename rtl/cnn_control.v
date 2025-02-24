//整体控制调度
`default_nettype none
module cnn_control(
        clk,
        rst_n,
        en,
        sram_din_rd,
        sram_din_rdaddr,
        sram_weight_rd,
        sram_weight_rdaddr,
        pe_array_sel,
        sram_bias_rd,
        sram_bias_rdaddr,
        sram_cnn1_wr,
        sram_cnn1_wraddr,
        sram_cnn1_rd,
        sram_cnn1_rdaddr,
        cnn_mux21_sel,
        sram_cnn2_wr,
        sram_cnn2_wraddr,
        finish,
        state
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    output reg sram_din_rd;
    output reg [8:0] sram_din_rdaddr;
    output reg sram_weight_rd;
    output reg [8:0] sram_weight_rdaddr;
    output reg pe_array_sel;
    output reg sram_bias_rd;
    output reg [3:0] sram_bias_rdaddr;
    output reg sram_cnn1_wr;
    output reg [4 : 0] sram_cnn1_wraddr;
    output reg sram_cnn1_rd;
    output reg [$clog2(20*64)-1:0] sram_cnn1_rdaddr;
    output reg cnn_mux21_sel;
    output reg sram_cnn2_wr;
    output reg [5:0] sram_cnn2_wraddr;
    output reg finish;


    //状态机
    output reg [3:0] state;
    localparam IDLE = 4'b0000;
    localparam FIRST_PREPAER = 4'b0001;
    localparam FIRST_CALCULATE = 4'b0010;
    localparam FIRST_FINISH = 4'b0011;
    localparam SECOND_PREPAER = 4'b0100;
    localparam SECOND_CALCULATE = 4'b0101;
    localparam SECOND_FINISH = 4'b0110;
    localparam THIRD_PREPAER = 4'b0111;
    localparam THIRD_CALCULATE = 4'b1000;
    localparam THIRD_FINISH = 4'b1001;


    reg                      counter_en;
    reg  [              6:0] counter_height_set;
    wire                     counter_finish;
    wire                     length_period_finish;
    wire [ $clog2(3*64)-1:0] weight_addr_offset;
    wire [$clog2(20*64)-1:0] picture_addr_offset;

    cnn_counter cnn_counter_inst (
                    .clk                 (clk),
                    .rst_n               (rst_n),
                    .en                  (counter_en),
                    .height              (counter_height_set[6:0]),
                    .weight_addr_offset  (weight_addr_offset),
                    .picture_addr_offset (picture_addr_offset),
                    .length_period_finish(length_period_finish),
                    .finish              (counter_finish)
                );

    reg length_period_finish_1st;

    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            length_period_finish_1st <= 0;
        end
        else
        begin
            length_period_finish_1st <= length_period_finish;
        end
    end


    reg counter_finish_1st;  //延迟一个周期
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            counter_finish_1st <= 0;
        end
        else
        begin
            counter_finish_1st <= counter_finish;
        end
    end
    //状态切换
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            state <= IDLE;
        end
        else
        begin
            case (state)
                IDLE:
                begin
                    if (en)
                    begin
                        state <= FIRST_PREPAER;
                    end
                    else
                    begin
                        state <= IDLE;
                    end
                end
                FIRST_PREPAER:
                begin
                    state <= FIRST_CALCULATE;
                end
                FIRST_CALCULATE:
                begin
                    if (counter_finish_1st)
                    begin
                        state <= FIRST_FINISH;
                    end
                    else
                    begin
                        state <= FIRST_CALCULATE;
                    end
                end
                FIRST_FINISH:
                begin
                    state <= SECOND_PREPAER;
                end
                SECOND_PREPAER:
                begin
                    state <= SECOND_CALCULATE;
                end
                SECOND_CALCULATE:
                begin
                    if (counter_finish_1st)
                    begin
                        state <= SECOND_FINISH;
                    end
                    else
                    begin
                        state <= SECOND_CALCULATE;
                    end
                end
                SECOND_FINISH:
                begin
                    state <= THIRD_PREPAER;
                end
                THIRD_PREPAER:
                begin
                    state <= THIRD_CALCULATE;
                end
                THIRD_CALCULATE:
                begin
                    if (counter_finish_1st)
                    begin
                        state <= THIRD_FINISH;
                    end
                    else
                    begin
                        state <= THIRD_CALCULATE;
                    end
                end
                THIRD_FINISH:
                begin
                    state <= IDLE;
                end
                default:
                begin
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
                THIRD_FINISH:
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
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                counter_en         = 0;
                counter_height_set = 0;
            end
            FIRST_PREPAER:
            begin
                counter_en         = 1;
                counter_height_set = 13;
            end
            FIRST_CALCULATE:
            begin
                counter_en         = 1;
                counter_height_set = 13;
            end
            FIRST_FINISH:
            begin
                counter_en         = 0;
                counter_height_set = 0;
            end
            SECOND_PREPAER:
            begin
                counter_en         = 1;
                counter_height_set = 64;
            end
            SECOND_CALCULATE:
            begin
                counter_en         = 1;
                counter_height_set = 64;
            end
            SECOND_FINISH:
            begin
                counter_en         = 0;
                counter_height_set = 0;
            end
            THIRD_PREPAER:
            begin
                counter_en         = 1;
                counter_height_set = 64;
            end
            THIRD_CALCULATE:
            begin
                counter_en         = 1;
                counter_height_set = 64;
            end
            THIRD_FINISH:
            begin
                counter_en         = 0;
                counter_height_set = 0;
            end
            default:
            begin
                counter_en         = 0;
                counter_height_set = 0;
            end
        endcase
    end

    //pe_array输出控制逻辑
    //特殊原因使用了时序逻辑控制
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            pe_array_sel <= 0;
        end
        else
        begin
            case (state)
                IDLE:
                begin
                    pe_array_sel <= 0;
                end
                FIRST_PREPAER:
                begin
                    pe_array_sel <= 1;
                end
                FIRST_CALCULATE:
                begin
                    if (length_period_finish_1st)
                    begin
                        pe_array_sel <= 1;
                    end
                    else
                    begin
                        pe_array_sel <= 0;
                    end
                end
                FIRST_FINISH:
                begin
                    pe_array_sel <= pe_array_sel;  //这个状态是什么不重要
                end
                SECOND_PREPAER:
                begin
                    pe_array_sel <= 1;
                end
                SECOND_CALCULATE:
                begin
                    if (length_period_finish_1st)
                    begin
                        pe_array_sel <= 1;
                    end
                    else
                    begin
                        pe_array_sel <= 0;
                    end
                end
                SECOND_FINISH:
                begin
                    pe_array_sel <= pe_array_sel;  //这个状态是什么不重要
                end
                THIRD_PREPAER:
                begin
                    pe_array_sel <= 1;
                end
                THIRD_CALCULATE:
                begin
                    if (length_period_finish_1st)
                    begin
                        pe_array_sel <= 1;
                    end
                    else
                    begin
                        pe_array_sel <= 0;
                    end
                end
                THIRD_FINISH:
                begin
                    pe_array_sel <= pe_array_sel;  //这个状态是什么不重要
                end
                default:
                begin
                    pe_array_sel <= 0;
                end
            endcase
        end
    end

    //sram_weight读控制逻辑
    //因为计数器设计之初就是考虑的即使计算所以这里用了组合逻辑
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            FIRST_PREPAER:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = weight_addr_offset;
            end
            FIRST_CALCULATE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = weight_addr_offset;
            end
            FIRST_FINISH:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            SECOND_PREPAER:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 3 * 13 + weight_addr_offset;
            end
            SECOND_CALCULATE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 3 * 13 + weight_addr_offset;
            end
            SECOND_FINISH:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            THIRD_PREPAER:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 3 * 13 + 3 * 64 + weight_addr_offset;
            end
            THIRD_CALCULATE:
            begin
                sram_weight_rd     = 1;
                sram_weight_rdaddr = 3 * 13 + 3 * 64 + weight_addr_offset;
            end
            THIRD_FINISH:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
            default:
            begin
                sram_weight_rd     = 0;
                sram_weight_rdaddr = 0;
            end
        endcase
    end
    //sram_din读控制
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            FIRST_PREPAER:
            begin
                sram_din_rd     = 1;
                sram_din_rdaddr = picture_addr_offset[8:0];
            end
            FIRST_CALCULATE:
            begin
                sram_din_rd     = 1;
                sram_din_rdaddr = picture_addr_offset[8:0];
            end
            FIRST_FINISH:
            begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            SECOND_PREPAER:
            begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            SECOND_CALCULATE:
            begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            SECOND_FINISH:
            begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            THIRD_PREPAER:
            begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            THIRD_CALCULATE:
            begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            THIRD_FINISH:
            begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
            default:
            begin
                sram_din_rd     = 0;
                sram_din_rdaddr = 0;
            end
        endcase
    end
    ///sram_bias控制逻辑这里也用组合逻辑
    always @(*)
    begin
        case (state)
            IDLE:
            begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
            FIRST_PREPAER:
            begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 0;
            end
            FIRST_CALCULATE:
            begin
                sram_bias_rdaddr = 0;
                if (length_period_finish_1st)
                begin
                    sram_bias_rd = 1;
                end
                else
                begin
                    sram_bias_rd = 0;
                end
            end
            FIRST_FINISH:
            begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
            SECOND_PREPAER:
            begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 1;
            end
            SECOND_CALCULATE:
            begin
                sram_bias_rdaddr = 1;
                if (length_period_finish_1st)
                begin
                    sram_bias_rd = 1;
                end
                else
                begin
                    sram_bias_rd = 0;
                end
            end
            SECOND_FINISH:
            begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
            THIRD_PREPAER:
            begin
                sram_bias_rd     = 1;
                sram_bias_rdaddr = 2;
            end
            THIRD_CALCULATE:
            begin
                sram_bias_rdaddr = 2;
                if (length_period_finish_1st)
                begin
                    sram_bias_rd = 1;
                end
                else
                begin
                    sram_bias_rd = 0;
                end
            end
            THIRD_FINISH:
            begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
            default:
            begin
                sram_bias_rd     = 0;
                sram_bias_rdaddr = 0;
            end
        endcase
    end

    ///sram_cnn1写控制
    //注意这里使用了时序逻辑
    //一方面是由于地址需要自增
    //另一方面是由于写使能由于时序控制会延时一个周期
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            sram_cnn1_wraddr <= 0;
            sram_cnn1_wr     <= 0;
        end
        else
        begin
            case (state)
                IDLE:
                begin
                    sram_cnn1_wraddr <= 0;
                    sram_cnn1_wr     <= 0;
                end
                FIRST_PREPAER:
                begin
                    sram_cnn1_wraddr <= 0;
                    sram_cnn1_wr     <= 0;
                end
                FIRST_CALCULATE:
                begin
                    if (length_period_finish_1st)
                    begin
                        sram_cnn1_wr <= 1;
                    end
                    else
                    begin
                        sram_cnn1_wr <= 0;
                    end
                    if (sram_cnn1_wr == 1)
                    begin
                        sram_cnn1_wraddr <= sram_cnn1_wraddr + 1;
                    end
                    else
                    begin
                        sram_cnn1_wraddr <= sram_cnn1_wraddr;
                    end
                end
                FIRST_FINISH:
                begin
                    sram_cnn1_wraddr <= 0;
                    sram_cnn1_wr     <= 0;
                end
                SECOND_PREPAER:
                begin
                    sram_cnn1_wraddr <= 0;
                    sram_cnn1_wr     <= 0;
                end
                SECOND_CALCULATE:
                begin
                    sram_cnn1_wraddr <= 0;
                    sram_cnn1_wr     <= 0;
                end
                SECOND_FINISH:
                begin
                    sram_cnn1_wraddr <= 0;
                    sram_cnn1_wr     <= 0;
                end
                THIRD_PREPAER:
                begin
                    sram_cnn1_wraddr <= 0;
                    sram_cnn1_wr     <= 0;
                end
                THIRD_CALCULATE:
                begin
                    sram_cnn1_wraddr <= 0;
                    sram_cnn1_wr     <= 0;
                end
                THIRD_FINISH:
                begin
                    sram_cnn1_wraddr <= 0;
                    sram_cnn1_wr     <= 0;
                end
                default:
                begin
                    sram_cnn1_wraddr <= 0;
                    sram_cnn1_wr     <= 0;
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
                cnn_mux21_sel = 0;
            end
            FIRST_PREPAER:
            begin
                cnn_mux21_sel = 0;
            end
            FIRST_CALCULATE:
            begin
                cnn_mux21_sel = 0;
            end
            FIRST_FINISH:
            begin
                cnn_mux21_sel = 0;
            end
            SECOND_PREPAER:
            begin
                cnn_mux21_sel = 1;
            end
            SECOND_CALCULATE:
            begin
                cnn_mux21_sel = 1;
            end
            SECOND_FINISH:
            begin
                cnn_mux21_sel = 1;
            end
            THIRD_PREPAER:
            begin
                cnn_mux21_sel = 1;
            end
            THIRD_CALCULATE:
            begin
                cnn_mux21_sel = 1;
            end
            THIRD_FINISH:
            begin
                cnn_mux21_sel = 1;
            end
            default:
            begin
                cnn_mux21_sel = 0;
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
            THIRD_PREPAER:
            begin
                sram_cnn1_rd     = 1;
                sram_cnn1_rdaddr = picture_addr_offset;
            end
            THIRD_CALCULATE:
            begin
                sram_cnn1_rd     = 1;
                sram_cnn1_rdaddr = picture_addr_offset;
            end
            THIRD_FINISH:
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

    ////sram_cnn2写控制
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            sram_cnn2_wraddr <= 0;
            sram_cnn2_wr     <= 0;
        end
        else
        begin
            case (state)
                IDLE:
                begin
                    sram_cnn2_wraddr <= 0;
                    sram_cnn2_wr     <= 0;
                end
                FIRST_PREPAER:
                begin
                    sram_cnn2_wraddr <= 0;
                    sram_cnn2_wr     <= 0;
                end
                FIRST_CALCULATE:
                begin
                    sram_cnn2_wraddr <= 0;
                    sram_cnn2_wr     <= 0;
                end
                FIRST_FINISH:
                begin
                    sram_cnn2_wraddr <= 0;
                    sram_cnn2_wr     <= 0;
                end
                SECOND_PREPAER:
                begin
                    sram_cnn2_wraddr <= 0;
                    sram_cnn2_wr     <= 0;
                end
                SECOND_CALCULATE:
                begin
                    if (length_period_finish_1st)
                    begin
                        sram_cnn2_wr <= 1;
                    end
                    else
                    begin
                        sram_cnn2_wr <= 0;
                    end
                    if (sram_cnn2_wr == 1)
                    begin
                        sram_cnn2_wraddr <= sram_cnn2_wraddr + 2;
                    end
                    else
                    begin
                        sram_cnn2_wraddr <= sram_cnn2_wraddr;
                    end
                end
                SECOND_FINISH:
                begin
                    sram_cnn2_wraddr <= 1;
                    sram_cnn2_wr     <= 0;
                end
                THIRD_PREPAER:
                begin
                    sram_cnn2_wraddr <= 1;
                    sram_cnn2_wr     <= 0;
                end
                THIRD_CALCULATE:
                begin
                    if (length_period_finish_1st)
                    begin
                        sram_cnn2_wr <= 1;
                    end
                    else
                    begin
                        sram_cnn2_wr <= 0;
                    end
                    if (sram_cnn2_wr == 1)
                    begin
                        sram_cnn2_wraddr <= sram_cnn2_wraddr + 2;
                    end
                    else
                    begin
                        sram_cnn2_wraddr <= sram_cnn2_wraddr;
                    end
                end
                THIRD_FINISH:
                begin
                    sram_cnn2_wraddr <= 0;
                    sram_cnn2_wr     <= 0;
                end
                default:
                begin
                    sram_cnn2_wraddr <= 0;
                    sram_cnn2_wr     <= 0;
                end
            endcase
        end
    end
endmodule  //control
