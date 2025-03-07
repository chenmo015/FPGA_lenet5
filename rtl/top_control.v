`default_nettype none
module top_control (
        clk,
        rst_n,
        en,
        sram_din_rd,
        sram_din_rdaddr,
        sram_weight_rd,
        sram_weight_rdaddr,
        finish
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    output reg sram_din_rd;
    output reg [9:0] sram_din_rdaddr;
    output reg sram_weight_rd;
    output reg [8:0] sram_weight_rdaddr;
    output wire finish;



    reg [3:0] state;
    localparam IDLE = 4'b0000;
    localparam CNN = 4'b0001;
    localparam LSTM = 4'b0010;
    localparam DENSE = 4'b0011;


    // cnn_control信号
    reg cnn_en;
    wire cnn_sram_weight_rd;
    wire [8:0] cnn_sram_weight_rdaddr;
    wire cnn_pe_array_sel;
    wire cnn_sram_bias_rd;
    wire [3:0] cnn_sram_bias_rdaddr;
    wire cnn_finish;
    wire [3:0] cnn_state;


    // dense_control信号
    reg dense_en;
    wire dense_sram_weight_rd;
    wire [$clog2(20*128)-1:0] dense_sram_weight_rdaddr;
    wire dense_pe_array_sel;
    wire dense_sram_bias_rd;
    wire [3:0] dense_sram_bias_rdaddr;
    wire dense_finish;


    assign finish=dense_finish;

    ///MARK:状态切换 各个层使能
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            state <= IDLE;
            cnn_en <= 0;
            dense_en <= 0;
        end
        else
        begin
            case (state)
                IDLE:
                begin
                    if (en)
                    begin
                        state  <= CNN;
                        cnn_en <= 1;
                    end
                    else
                    begin
                        state <= IDLE;
                    end
                end
                CNN:
                begin
                    cnn_en <= 0;
                    if (cnn_finish)
                    begin
                        state   <= DENSE;
                        dense_en <= 1;
                    end
                    else
                    begin
                        state <= CNN;
                    end
                end
                DENSE:
                begin
                    dense_en <= 0;
                    if (dense_finish)
                    begin
                        state <= IDLE;
                    end
                    else
                    begin
                        state <= DENSE;
                    end
                end
                default:
                begin
                    state <= IDLE;
                end
            endcase
        end
    end



endmodule  //top_control
