`default_nettype none
module top_control (
        clk,
        rst_n,
        en,
        pooling_data_valid,
        sram_din_rd,
        sram_din_rdaddr,
        sram_weight_rd,
        sram_weight_rdaddr,
        sram_bias_rd,
        sram_bias_rdaddr,
        pooling_array_en,
        rule_data_en,
        sram_cnn1_wr,
        sram_cnn1_wraddr,
        sram_cnn1_rd,
        sram_cnn1_rdaddr,
        cnn_mux21_sel,
        sram_cnn2_wr,
        sram_cnn2_wraddr,
        sram_cnn2_rd,
        sram_cnn2_rdaddr,
        sram_dense1_wr,
        sram_dense1_wraddr,
        sram_dense1_rd,
        sram_dense1_rdaddr,
        mux21_dense_sel,
        finish
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    input wire pooling_data_valid;
    output reg sram_din_rd;
    output reg [9:0] sram_din_rdaddr;
    output reg sram_weight_rd;
    output reg [8:0] sram_weight_rdaddr;
    output reg sram_bias_rd;
    output reg [1:0] sram_bias_rdaddr;
    output wire pooling_array_en;
    output wire rule_data_en;
    output wire sram_cnn1_wr;
    output wire [9 : 0] sram_cnn1_wraddr;
    output wire sram_cnn1_rd;
    output wire [13:0] sram_cnn1_rdaddr;
    output wire cnn_mux21_sel;
    output wire sram_cnn2_wr;
    output wire [5:0] sram_cnn2_wraddr;
    output wire sram_cnn2_rd;
    output wire [7:0] sram_cnn2_rdaddr;
    output wire sram_dense1_wr;
    output wire sram_dense1_wraddr;
    output wire sram_dense1_rd;
    output wire [3:0] sram_dense1_rdaddr;
    output wire mux21_dense_sel;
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


    assign finish = dense_finish;

    ///MARK:状态切换 各个层使能
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            cnn_en <= 0;
            dense_en <= 0;
        end
        else begin
            case (state)
                IDLE: begin
                    if (en) begin
                        state  <= CNN;
                        cnn_en <= 1;
                    end
                    else begin
                        state <= IDLE;
                    end
                end
                CNN: begin
                    cnn_en <= 0;
                    if (cnn_finish) begin
                        state <= DENSE;
                        dense_en <= 1;
                    end
                    else begin
                        state <= CNN;
                    end
                end
                DENSE: begin
                    dense_en <= 0;
                    if (dense_finish) begin
                        state <= IDLE;
                    end
                    else begin
                        state <= DENSE;
                    end
                end
                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end


    cnn_control u_cnn_control (
                    .clk               (clk),
                    .rst_n             (rst_n),
                    .en                (cnn_en),
                    .pooling_data_valid(pooling_data_valid),

                    .sram_din_rd       (sram_din_rd),
                    .sram_din_rdaddr   (sram_din_rdaddr),
                    .sram_weight_rd    (cnn_sram_weight_rd),
                    .sram_weight_rdaddr(cnn_sram_weight_rdaddr),
                    .pe_array_sel      (cnn_pe_array_sel),
                    .sram_bias_rd      (cnn_sram_bias_rd),
                    .sram_bias_rdaddr  (cnn_sram_bias_rdaddr),
                    .pooling_array_en  (pooling_array_en),
                    .rule_data_en      (rule_data_en),
                    .sram_cnn1_wr      (sram_cnn1_wr),
                    .sram_cnn1_wraddr  (sram_cnn1_wraddr),
                    .sram_cnn1_rd      (sram_cnn1_rd),
                    .sram_cnn1_rdaddr  (sram_cnn1_rdaddr),
                    .cnn_mux21_sel     (cnn_mux21_sel),
                    .sram_cnn2_wr      (sram_cnn2_wr),
                    .sram_cnn2_wraddr  (sram_cnn2_wraddr),
                    .finish            (cnn_finish)
                );

    dense_control u_dense_control (
                      .clk  (clk),
                      .rst_n(rst_n),
                      .en   (en),

                      .sram_cnn2_rd      (sram_cnn2_rd),
                      .sram_cnn2_rdaddr  (sram_cnn2_rdaddr),
                      .sram_weight_rd    (dense_sram_weight_rd),
                      .sram_weight_rdaddr(dense_sram_weight_rdaddr),
                      .pe_array_sel      (dense_pe_array_sel),
                      .sram_bias_rd      (dense_sram_bias_rd),
                      .sram_bias_rdaddr  (dense_sram_bias_rdaddr),
                      .sram_dense1_wr    (sram_dense1_wr),
                      .sram_dense1_wraddr(sram_dense1_wraddr),
                      .sram_dense1_rd    (sram_dense1_rd),
                      .sram_dense1_rdaddr(sram_dense1_rdaddr),
                      .mux21_dense_sel   (mux21_dense_sel),
                      .finish            (dense_finish)
                  );


endmodule  //top_control
