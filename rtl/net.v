`default_nettype none
module net (
        clk,
        rst_n,
        en,
        sram_din_wr,
        sram_din_wraddr,
        sram_din_din,
        num_out,
        finish
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;
    input wire sram_din_wr;
    input wire [9:0] sram_din_wraddr;
    input wire [15:0] sram_din_din;
    output wire [3:0] num_out;
    output wire finish;


    wire sram_din_rd;
    wire [9:0] sram_din_rdaddr;
    wire [15:0] sram_din_dout;

    wire sram_weight_rd;
    wire [9:0] sram_weight_rdaddr;
    wire [16*16-1:0] sram_weight_dout;
    wire sram_bias_rd;
    wire [1:0] sram_bias_rdaddr;
    wire [16*16-1:0] sram_bias_dout;

    wire pe_array_sel;
    wire [16*16-1:0] pe_array_dout;
    wire [16*16-1:0] relu_array_dout;

    wire pooling_array_en;
    wire rule_data_en;
    wire [16*16-1:0] pooling_array_dout;
    wire pooling_data_valid;

    wire mux21_cnn_sel;
    wire [15:0] mux21_cnn_dout;

    wire sram_cnn1_wr;
    wire [$clog2(12*12)-1:0] sram_cnn1_wraddr;
    wire sram_cnn1_rd;
    wire [$clog2(12*12*16)-1:0] sram_cnn1_rdaddr;
    wire [15:0] sram_cnn1_dout;

    wire sram_cnn2_wr;
    wire [$clog2(4*4)-1:0] sram_cnn2_wraddr;
    wire sram_cnn2_rd;
    wire [$clog2(4*4*16)-1:0] sram_cnn2_rdaddr;
    wire [15:0] sram_cnn2_dout;


    wire mux21_dense_sel;
    wire [15:0] mux21_dense_dout;

    wire sram_dense1_wr;
    wire sram_dense1_wraddr;
    wire sram_dense1_rd;
    wire [3:0] sram_dense1_rdaddr;
    wire [15:0] sram_dense1_dout;



    wire mux21_top_sel;
    wire [15:0] mux21_top_dout;

    wire dense_finish;
    net_control u_net_control (
                    .clk               (clk),
                    .rst_n             (rst_n),
                    .en                (en),
                    .pooling_data_valid(pooling_data_valid),

                    .sram_din_rd       (sram_din_rd),
                    .sram_din_rdaddr   (sram_din_rdaddr),
                    .sram_weight_rd    (sram_weight_rd),
                    .sram_weight_rdaddr(sram_weight_rdaddr),
                    .sram_bias_rd      (sram_bias_rd),
                    .sram_bias_rdaddr  (sram_bias_rdaddr),
                    .pooling_array_en  (pooling_array_en),
                    .rule_data_en      (rule_data_en),
                    .sram_cnn1_wr      (sram_cnn1_wr),
                    .sram_cnn1_wraddr  (sram_cnn1_wraddr),
                    .sram_cnn1_rd      (sram_cnn1_rd),
                    .sram_cnn1_rdaddr  (sram_cnn1_rdaddr),
                    .mux21_cnn_sel     (mux21_cnn_sel),
                    .sram_cnn2_wr      (sram_cnn2_wr),
                    .sram_cnn2_wraddr  (sram_cnn2_wraddr),
                    .sram_cnn2_rd      (sram_cnn2_rd),
                    .sram_cnn2_rdaddr  (sram_cnn2_rdaddr),
                    .sram_dense1_wr    (sram_dense1_wr),
                    .sram_dense1_wraddr(sram_dense1_wraddr),
                    .sram_dense1_rd    (sram_dense1_rd),
                    .sram_dense1_rdaddr(sram_dense1_rdaddr),
                    .mux21_dense_sel   (mux21_dense_sel),
                    .pe_array_sel      (pe_array_sel),
                    .mux21_top_sel     (mux21_top_sel),
                    .finish            (dense_finish)
                );


    sram_din sram_din (
                 .clk(clk),
                 .rst_n(rst_n),
                 .wr_en(sram_din_wr),
                 .wr_addr(sram_din_wraddr),
                 .din(sram_din_din),
                 .rd_en(sram_din_rd),
                 .rd_addr(sram_din_rdaddr),
                 .dout(sram_din_dout)
             );

    sram_weight sram_weight_inst (
                    .clk(clk),
                    .rst_n(rst_n),
                    .wr_en(0),
                    .wr_addr(0),
                    .din(0),
                    .rd_en(sram_weight_rd),
                    .rd_addr(sram_weight_rdaddr),
                    .dout(sram_weight_dout)
                );
    sram_bias sram_bias_inst (
                  .clk(clk),
                  .rst_n(rst_n),
                  .wr_en(0),
                  .wr_addr(0),
                  .din(0),
                  .rd_en(sram_bias_rd),
                  .rd_addr(sram_bias_rdaddr),
                  .dout(sram_bias_dout)
              );

    sram_cnn1 sram_cnn1_inst (
                  .clk(clk),
                  .rst_n(rst_n),
                  .wr_en(sram_cnn1_wr),
                  .wr_addr(sram_cnn1_wraddr),
                  .din(pooling_array_dout),
                  .rd_en(sram_cnn1_rd),
                  .rd_addr(sram_cnn1_rdaddr),
                  .dout(sram_cnn1_dout)
              );



    sram_cnn2 sram_cnn2_inst (
                  .clk(clk),
                  .rst_n(rst_n),
                  .wr_en(sram_cnn2_wr),
                  .wr_addr(sram_cnn2_wraddr),
                  .din(pooling_array_dout),
                  .rd_en(sram_cnn2_rd),
                  .rd_addr(sram_cnn2_rdaddr),
                  .dout(sram_cnn2_dout)
              );

    sram_desnse1 sram_desnse1_inst (
                     .clk(clk),
                     .rst_n(rst_n),
                     .wr_en(sram_dense1_wr),
                     .wr_addr(sram_dense1_wraddr),
                     .din(relu_array_dout),
                     .rd_en(sram_dense1_rd),
                     .rd_addr(sram_dense1_rdaddr),
                     .dout(sram_dense1_dout)
                 );

    mux21 mux21_cnn_inst (
              .a  (sram_din_dout),
              .b  (sram_cnn1_dout),
              .sel(mux21_cnn_sel),
              .o  (mux21_cnn_dout)
          );

    mux21 mux21_dense_inst (
              .a  (sram_cnn2_dout),
              .b  (sram_dense1_dout),
              .sel(mux21_dense_sel),
              .o  (mux21_dense_dout)
          );

    mux21 mux21_top_inst (
              .a  (mux21_cnn_dout),
              .b  (mux21_dense_dout),
              .sel(mux21_top_sel),
              .o  (mux21_top_dout)
          );

    pe_array pe_array_inst (
                 .clk(clk),
                 .rst_n(rst_n),
                 .clear(0),
                 .mult_a(mux21_top_dout),
                 .mult_b(sram_weight_dout),
                 .add_c(sram_bias_dout),
                 .sel(pe_array_sel),
                 .out_p(pe_array_dout)
             );

    relu_array relu_array_inst (
                   .in(pe_array_dout),
                   .relu_out(relu_array_dout)
               );

    pooling_array pooling_array_inst (
                      .clk(clk),
                      .rst_n(rst_n),
                      .en(pooling_array_en),
                      .rule_data_en(rule_data_en),
                      .rule_data_in(relu_array_dout),
                      .out_data(pooling_array_dout),
                      .valid(pooling_data_valid)
                  );
    max max_inst (
            .clk(clk),
            .rst_n(rst_n),
            .en(dense_finish),
            .din(pe_array_dout[16*10-1:0]),
            .valid(finish),
            .dout(num_out)
        );

    //////打印输出
    genvar i;
    integer j = 0;

    generate
        for (i = 0; i < 16; i = i + 1) begin : inst
            always @(posedge clk) begin
                if (sram_cnn1_wr) begin
                    if (i == 0) begin
                        $display("conv1------------%d -------------", sram_cnn1_wraddr);
                        $display("%d %04h  ", i, pooling_array_dout[16*i+15:16*i]);
                    end
                    else begin
                        $display("%d %04h  ", i, pooling_array_dout[16*i+15:16*i]);
                    end
                end
                if (sram_cnn2_wr) begin
                    if (i == 0) begin
                        $display("conv2------------%d -------------", sram_cnn2_wraddr);
                        $display("%d %04h  ", i, pooling_array_dout[16*i+15:16*i]);
                    end
                    else begin
                        $display("%d %04h  ", i, pooling_array_dout[16*i+15:16*i]);
                    end
                end
                if (sram_dense1_wr) begin
                    if (i == 0) begin
                        $display("dense1----------%d -------------", sram_dense1_wraddr);
                        $display("%d %04h  ", i, relu_array_dout[16*i+15:16*i]);
                    end
                    else begin
                        $display("%d %04h  ", i, relu_array_dout[16*i+15:16*i]);
                    end
                end

                if (dense_finish) begin
                    if (i == 0) begin
                        $display("---end-----",);
                        $display("%d %04h  ", i, pe_array_dout[16*i+15:16*i]);
                    end
                    else begin
                        $display("%d %04h  ", i, pe_array_dout[16*i+15:16*i]);
                    end
                end
            end
        end
    endgenerate
endmodule  //top
