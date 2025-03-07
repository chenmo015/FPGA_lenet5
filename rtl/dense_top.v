`default_nettype none
module dense_top (
        clk,
        rst_n,
        en
    );
    input wire clk;
    input wire rst_n;
    input wire en;


    wire sram_weight_rd;
    wire [9:0] sram_weight_rdaddr;
    wire [16*16-1:0] sram_weight_dout;

    wire sram_din_rd;
    wire [9:0] sram_din_rdaddr;
    wire [15:0] sram_din_dout;

    wire sram_bias_rd;
    wire [1:0] sram_bias_rdaddr;
    wire [16*16-1:0] sram_bias_dout;



    wire mux21_dense_sel;
    wire [15:0]mux21_dense_dout;

    wire pe_array_sel;

    wire [16*16-1:0] pe_array_dout;
    wire [16*16-1:0] relu_array_dout;


    wire sram_cnn2_wr;
    wire [$clog2(4*4)-1:0] sram_cnn2_wraddr;
    wire sram_cnn2_rd;
    wire [$clog2(4*4*16)-1:0] sram_cnn2_rdaddr;
    wire [15:0] sram_cnn2_dout;


    wire sram_dense1_wr;
    wire sram_dense1_wraddr;
    wire sram_dense1_rd;
    wire [3:0] sram_dense1_rdaddr;
    wire  [15:0] sram_dense1_dout;


    wire dense_finish;

    dense_control  dense_control_inst (
                       .clk(clk),
                       .rst_n(rst_n),
                       .en(en),
                       .sram_cnn2_rd(sram_cnn2_rd),
                       .sram_cnn2_rdaddr(sram_cnn2_rdaddr),
                       .sram_weight_rd(sram_weight_rd),
                       .sram_weight_rdaddr(sram_weight_rdaddr),
                       .pe_array_sel(pe_array_sel),
                       .sram_bias_rd(sram_bias_rd),
                       .sram_bias_rdaddr(sram_bias_rdaddr),
                       .sram_dense1_wr(sram_dense1_wr),
                       .sram_dense1_wraddr(sram_dense1_wraddr),
                       .sram_dense1_rd(sram_dense1_rd),
                       .sram_dense1_rdaddr(sram_dense1_rdaddr),
                       .mux21_dense_sel(mux21_dense_sel),
                       .finish(dense_finish)
                   );

    sram_weight sram_weight_inst (
                    .clk(clk),
                    .rst_n(rst_n),
                    .wr_en(0),
                    .wr_addr(0),
                    .din(0),
                    .rd_en(sram_weight_rd),
                    .rd_addr(425+sram_weight_rdaddr),
                    .dout(sram_weight_dout)
                );
    sram_bias sram_bias_inst (
                  .clk(clk),
                  .rst_n(rst_n),
                  .wr_en(0),
                  .wr_addr(0),
                  .din(0),
                  .rd_en(sram_bias_rd),
                  .rd_addr(2+sram_bias_rdaddr),
                  .dout(sram_bias_dout)
              );

    mux21 mux21_dense_inst (
              .a  (sram_cnn2_dout),
              .b  (sram_dense1_dout),
              .sel(mux21_dense_sel),
              .o  (mux21_dense_dout)
          );

    pe_array pe_array_inst (
                 .clk(clk),
                 .rst_n(rst_n),
                 .clear(0),
                 .mult_a(mux21_dense_dout),
                 .mult_b(sram_weight_dout),
                 .add_c(sram_bias_dout),
                 .sel(pe_array_sel),
                 .out_p(pe_array_dout)
             );

    relu_array relu_array_inst (
                   .in(pe_array_dout),
                   .relu_out(relu_array_dout)
               );

    sram_cnn2 sram_cnn2_inst (
                  .clk(clk),
                  .rst_n(rst_n),
                  .wr_en(0),
                  .wr_addr(0),
                  .din(0),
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

    //////打印输出
    genvar i;
    integer j = 0;
    generate
        for (i = 0; i < 16; i = i + 1) begin : inst
            always @(posedge clk) begin
                if (sram_dense1_wr) begin
                    if (i == 0) begin
                        $display("--------------%d -------------", j);
                        j = j + 1;
                        $display("%d %04h  ", i, relu_array_dout[16*i+15:16*i]);
                    end
                    else begin
                        $display("%d %04h  ", i, relu_array_dout[16*i+15:16*i]);
                    end
                end

                if (dense_finish) begin
                    if (i == 0) begin
                        $display("---end-----", );
                        $display("%d %04h  ", i, pe_array_dout[16*i+15:16*i]);
                    end
                    else begin
                        $display("%d %04h  ", i, pe_array_dout[16*i+15:16*i]);
                    end
                end
            end
        end
    endgenerate
endmodule  //dense_top_test
