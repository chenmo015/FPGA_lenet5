///单层测试
`default_nettype none
module cnn_top (
        clk,
        rst_n,
        en,
        sram_cnn2_rd,
        sram_cnn2_rdaddr,
        sram_cnn2_dout
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;

    input wire sram_cnn2_rd;
    input wire [$clog2(20*128)-1:0]sram_cnn2_rdaddr;
    output wire [15:0]sram_cnn2_dout;

    wire [8:0] sram_weight_rdaddr;
    wire [8:0] sram_din_rdaddr;
    wire sram_din_rd;
    wire pe_array_sel;
    wire sram_weight_rd;
    wire sram_bias_rd;
    wire [16*64-1:0]sram_weight_dout;
    wire [15:0] sram_din_dout;
    wire [64*16-1: 0] sram_bias_dout;
    wire [64*16-1: 0] pe_array_dout;
    wire [64*16-1: 0] relu_array_dout;

    wire [3:0]sram_bias_rdaddr;
    wire sram_cnn1_wr;
    wire sram_cnn1_rd;
    wire [4:0]sram_cnn1_wraddr;
    wire [$clog2(20*64)-1:0]sram_cnn1_rdaddr;
    wire [15:0]sram_cnn1_dout;

    wire cnn_mux21_sel;
    wire [15:0]cnn_mux21_dout;

    wire sram_cnn2_wr;
    wire [5:0]sram_cnn2_wraddr;
    // wire sram_cnn2_rd;
    // wire [4:0]sram_cnn2_rdaddr;
    // wire [15:0]sram_cnn2_dout;

    cnn_control_test  cnn_control_test_inst (
                          .clk(clk),
                          .rst_n(rst_n),
                          .en(en),
                          .sram_din_rd(sram_din_rd),
                          .sram_din_rdaddr(sram_din_rdaddr),
                          .sram_weight_rd(sram_weight_rd),
                          .sram_weight_rdaddr(sram_weight_rdaddr),
                          .pe_array_sel(pe_array_sel),
                          .sram_bias_rd(sram_bias_rd),
                          .sram_bias_rdaddr(sram_bias_rdaddr),
                          .sram_cnn1_wr(sram_cnn1_wr),
                          .sram_cnn1_wraddr(sram_cnn1_wraddr),
                          .sram_cnn1_rd(sram_cnn1_rd),
                          .sram_cnn1_rdaddr(sram_cnn1_rdaddr),
                          .cnn_mux21_sel(cnn_mux21_sel),
                          .sram_cnn2_wr(sram_cnn2_wr),
                          .sram_cnn2_wraddr(sram_cnn2_wraddr)
                      );


    sram_din  sram_din(
                  .clk(clk),
                  .rst_n(rst_n),
                  .wr_en(0),
                  .wr_addr(0),
                  .din(0),
                  .rd_en(sram_din_rd),
                  .rd_addr(sram_din_rdaddr),
                  .dout(sram_din_dout)
              );

    sram_weight  sram_weight_inst (
                     .clk(clk),
                     .rst_n(rst_n),
                     .wr_en(0),
                     .wr_addr(0),
                     .din(0),
                     .rd_en(sram_weight_rd),
                     .rd_addr(sram_weight_rdaddr),
                     .dout(sram_weight_dout)
                 );
    sram_bias  sram_bias_inst (
                   .clk(clk),
                   .rst_n(rst_n),
                   .wr_en(0),
                   .wr_addr(0),
                   .din(0),
                   .rd_en(sram_bias_rd),
                   .rd_addr(sram_bias_rdaddr),
                   .dout(sram_bias_dout[64*16-1: 0])
               );

    mux21  cnn_mux21_inst (
               .a(sram_din_dout),
               .b(sram_cnn1_dout),
               .sel(cnn_mux21_sel),
               .o(cnn_mux21_dout)
           );

    pe_array  pe_array_inst (
                  .clk(clk),
                  .rst_n(rst_n),
                  .clear(0),
                  .mult_a(cnn_mux21_dout),
                  .mult_b(sram_weight_dout),
                  .add_c(sram_bias_dout[64*16-1: 0]),
                  .sel(pe_array_sel),
                  .out_p(pe_array_dout)
              );

    relu_array  relu_array_inst (
                    .in(pe_array_dout),
                    .relu_out(relu_array_dout)
                );

    sram_cnn1  sram_cnn1_inst (
                   .clk(clk),
                   .rst_n(rst_n),
                   .wr_en(sram_cnn1_wr),
                   .wr_addr(sram_cnn1_wraddr),
                   .din(relu_array_dout),
                   .rd_en(sram_cnn1_rd),
                   .rd_addr(sram_cnn1_rdaddr),
                   .dout(sram_cnn1_dout)
               );

    sram_cnn2  sram_cnn2_inst (
                   .clk(clk),
                   .rst_n(rst_n),
                   .wr_en(sram_cnn2_wr),
                   .wr_addr(sram_cnn2_wraddr),
                   .din(relu_array_dout),
                   .rd_en(sram_cnn2_rd),
                   .rd_addr(sram_cnn2_rdaddr),
                   .dout(sram_cnn2_dout)
               );
    //////打印输出
    genvar i;
    integer j=0;
    generate
        for (i = 0; i < 64; i = i + 1)
        begin : inst
            always @(posedge clk)
            begin
                if(sram_cnn2_wr)
                begin
                    if(i==0)
                    begin
                        $display("--------------%d -------------",j);
                        j=j+1;
                        $display("%d %04h  ",i,relu_array_dout[16*i+15:16*i]);
                    end
                    else begin
                        $display("%d %04h  ",i,relu_array_dout[16*i+15:16*i]);
                    end

                end
            end
        end
    endgenerate



    // always @(posedge clk)
    // begin
    //     $display("%04h %04h %04h %04h",sram_din_dout,sram_weight_dout[95:80],sram_bias_dout[95:80],pe_array_dout[95:80]);
    // end

endmodule //top
