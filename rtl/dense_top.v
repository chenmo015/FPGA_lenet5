`default_nettype none
module dense_top (
        clk,
        rst_n,
        en
    );
    input wire clk;
    input wire rst_n;
    input wire en;


    wire             sram_lstm2_rd;
    wire [      5:0] sram_lstm2_rdaddr;
    wire [     15:0] sram_lstm2_dout;

    wire [16*64-1:0] sram_weight_dout;
    wire             sram_weight_rd;
    wire [     10:0] sram_weight_rdaddr;

    wire [     15:0] sram_din_dout;
    wire [64*16-1:0] sram_bias_dout;

    wire             sram_bias_rd;
    wire [      3:0] sram_bias_rdaddr;

    wire [      1:0] mux31_dense_sel;

    wire [     15:0] mux31_dense_dout;
    wire             pe_array_sel;
    wire [64*16-1:0] pe_array_dout;
    wire [64*16-1:0] relu_array_dout;

    wire             sram_dense1_wr;
    wire             sram_dense1_wraddr;
    wire             sram_dense1_rd;
    wire [      6:0] sram_dense1_rdaddr;
    wire [     15:0] sram_dense1_dout;


    wire             sram_dense2_wr;
    wire             sram_dense2_wraddr;
    wire             sram_dense2_rd;
    wire [      5:0] sram_dense2_rdaddr;
    wire [     15:0] sram_dense2_dout;
    dense_control dense_control_inst (
                           .clk               (clk),
                           .rst_n             (rst_n),
                           .en                (en),
                           .sram_lstm2_rd     (sram_lstm2_rd),
                           .sram_lstm2_rdaddr (sram_lstm2_rdaddr),
                           .sram_weight_rd    (sram_weight_rd),
                           .sram_weight_rdaddr(sram_weight_rdaddr),
                           .pe_array_sel      (pe_array_sel),
                           .sram_bias_rd      (sram_bias_rd),
                           .sram_bias_rdaddr  (sram_bias_rdaddr),
                           .sram_dense1_wr    (sram_dense1_wr),
                           .sram_dense1_wraddr(sram_dense1_wraddr),
                           .sram_dense1_rd    (sram_dense1_rd),
                           .sram_dense1_rdaddr(sram_dense1_rdaddr),
                           .mux31_dense_sel   (mux31_dense_sel),
                           .sram_dense2_wr    (sram_dense2_wr),
                           .sram_dense2_wraddr(sram_dense2_wraddr),
                           .sram_dense2_rd    (sram_dense2_rd),
                           .sram_dense2_rdaddr(sram_dense2_rdaddr)
                       );


    sram_lstm2 sram_lstm2_inst (
                   .clk    (clk),
                   .rst_n  (rst_n),
                   .wr_en  (0),
                   .wr_addr(0),
                   .din    (0),
                   .rd_en  (sram_lstm2_rd),
                   .rd_addr(sram_lstm2_rdaddr),
                   .dout   (sram_lstm2_dout)
               );


    sram_weight sram_weight_inst (
                    .clk    (clk),
                    .rst_n  (rst_n),
                    .wr_en  (0),
                    .wr_addr(0),
                    .din    (0),
                    .rd_en  (sram_weight_rd),
                    .rd_addr(sram_weight_rdaddr + 423 + 1280),  //423是卷积层的参数量//1280是lstm层的参数量
                    .dout   (sram_weight_dout)
                );
    sram_bias sram_bias_inst (
                  .clk    (clk),
                  .rst_n  (rst_n),
                  .wr_en  (0),
                  .wr_addr(0),
                  .din    (0),
                  .rd_en  (sram_bias_rd),
                  .rd_addr(sram_bias_rdaddr + 3 + 8),  //3是卷积层的参数量
                  .dout   (sram_bias_dout[64*16-1:0])
              );

    sram_desnse1 sram_desnse1_inst (
                     .clk    (clk),
                     .rst_n  (rst_n),
                     .wr_en  (sram_dense1_wr),
                     .wr_addr(sram_dense1_wraddr),
                     .din    (relu_array_dout),
                     .rd_en  (sram_dense1_rd),
                     .rd_addr(sram_dense1_rdaddr),
                     .dout   (sram_dense1_dout)
                 );
    sram_desnse2  sram_desnse2_inst (
                      .clk(clk),
                      .rst_n(rst_n),
                      .wr_en  (sram_dense2_wr),
                      .wr_addr(sram_dense2_wraddr),
                      .din    (relu_array_dout),
                      .rd_en  (sram_dense2_rd),
                      .rd_addr(sram_dense2_rdaddr),
                      .dout   (sram_dense2_dout)
                  );

    mux31 mux31_dense_inst (
              .a  (sram_lstm2_dout),
              .b  (sram_dense1_dout),
              .c  (sram_dense2_dout),
              .sel(mux31_dense_sel),
              .o  (mux31_dense_dout)
          );
    pe_array pe_array_inst (
                 .clk   (clk),
                 .rst_n (rst_n),
                 .clear (0),
                 .mult_a(mux31_dense_dout),
                 .mult_b(sram_weight_dout),
                 .add_c (sram_bias_dout[64*16-1:0]),
                 .sel   ({64{pe_array_sel}}),
                 .out_p (pe_array_dout)
             );
    relu_array relu_array_inst (
                   .in      (pe_array_dout),
                   .relu_out(relu_array_dout)
               );

    //////打印输出
    genvar i;
    integer j = 0;
    generate
        for (i = 0;
                i < 64;
                i = i + 1)
        begin : inst
            always @(posedge clk)
            begin
                if (sram_dense1_wr)
                begin
                    if (i == 0)
                    begin
                        $display("--------------%d -------------", j);
                        j = j + 1;
                        $display("%d %04h  ", i, relu_array_dout[16*i+15:16*i]);
                    end
                    else
                    begin
                        $display("%d %04h  ", i, relu_array_dout[16*i+15:16*i]);
                    end

                end
            end
        end
    endgenerate
endmodule  //dense_top_test
