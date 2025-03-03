///单层测试
`default_nettype none
module cnn_top (
        clk,
        rst_n,
        en,
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire en;


    wire [8:0] sram_weight_rdaddr;
    wire [9:0] sram_din_rdaddr;
    wire sram_din_rd;
    wire pe_array_sel;
    wire sram_weight_rd;
    wire sram_bias_rd;
    wire [16*16-1:0]sram_weight_dout;
    wire [15:0] sram_din_dout;
    wire [16*16-1: 0] sram_bias_dout;
    wire [16*16-1: 0] pe_array_dout;
    wire [16*16-1: 0] relu_array_dout;

    wire rule_data_en;
    wire [16*16-1: 0] pooling_array_dout;
    wire pooling_data_valid;


    wire [3:0]sram_bias_rdaddr;
    wire sram_cnn1_wr;
    wire [9:0]sram_cnn1_wraddr;
    wire sram_cnn1_rd;
    wire [$clog2(20*64)-1:0]sram_cnn1_rdaddr;
    wire [15:0]sram_cnn1_dout;


    // cnn_control  cnn_control_inst (
    //                       .clk(clk),
    //                       .rst_n(rst_n),
    //                       .en(en),
    //                       .sram_din_rd(sram_din_rd),
    //                       .sram_din_rdaddr(sram_din_rdaddr),
    //                       .sram_weight_rd(sram_weight_rd),
    //                       .sram_weight_rdaddr(sram_weight_rdaddr),
    //                       .pe_array_sel(pe_array_sel),
    //                       .sram_bias_rd(sram_bias_rd),
    //                       .sram_bias_rdaddr(sram_bias_rdaddr),
    //                       .sram_cnn1_wr(sram_cnn1_wr),
    //                       .sram_cnn1_wraddr(sram_cnn1_wraddr),
    //                       .sram_cnn1_rd(sram_cnn1_rd),
    //                       .sram_cnn1_rdaddr(sram_cnn1_rdaddr),
    //                   );

    // cnn_control  cnn_control_inst (
    //                  .clk(clk),
    //                  .rst_n(rst_n),
    //                  .en(en),
    //                  .sram_din_rd(sram_din_rd),
    //                  .sram_din_rdaddr(sram_din_rdaddr),
    //                  .sram_weight_rd(sram_weight_rd),
    //                  .sram_weight_rdaddr(sram_weight_rdaddr),
    //                  .pe_array_sel(pe_array_sel),
    //                  .sram_bias_rd(sram_bias_rd),
    //                  .sram_bias_rdaddr(sram_bias_rdaddr),
    //                  .sram_cnn1_wr(sram_cnn1_wr),
    //                  .sram_cnn1_wraddr(sram_cnn1_wraddr)
    //              );

    cnn_control  u_cnn_control (
                     .clk                     ( clk                  ),
                     .rst_n                   ( rst_n                ),
                     .en                      ( en                   ),
                     .pooling_data_valid      ( pooling_data_valid   ),

                     .sram_din_rd             ( sram_din_rd          ),
                     .sram_din_rdaddr         ( sram_din_rdaddr      ),
                     .sram_weight_rd          ( sram_weight_rd       ),
                     .sram_weight_rdaddr      ( sram_weight_rdaddr   ),
                     .pe_array_sel            ( pe_array_sel         ),
                     .sram_bias_rd            ( sram_bias_rd         ),
                     .sram_bias_rdaddr        ( sram_bias_rdaddr     ),
                     .rule_data_en            ( rule_data_en         ),
                     .sram_cnn1_wraddr        ( sram_cnn1_wraddr     )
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
                   .dout(sram_bias_dout)
               );


    pe_array  pe_array_inst (
                  .clk(clk),
                  .rst_n(rst_n),
                  .clear(0),
                  .mult_a(sram_din_dout),
                  .mult_b(sram_weight_dout),
                  .add_c(sram_bias_dout),
                  .sel(pe_array_sel),
                  .out_p(pe_array_dout)
              );

    relu_array  relu_array_inst (
                    .in(pe_array_dout),
                    .relu_out(relu_array_dout)
                );

    pooling_array  pooling_array_inst (
                       .clk(clk),
                       .rst_n(rst_n),
                       .en(1),
                       .rule_data_en(rule_data_en),
                       .rule_data_in(relu_array_dout),
                       .out_data(pooling_array_dout),
                       .valid(pooling_data_valid)
                   );

    assign sram_cnn1_wr=pooling_data_valid;
    sram_cnn1  sram_cnn1_inst (
                   .clk(clk),
                   .rst_n(rst_n),
                   .wr_en(sram_cnn1_wr),
                   .wr_addr(sram_cnn1_wraddr),
                   .din(pooling_array_dout),
                   .rd_en(0),
                   .rd_addr(0),
                   .dout(sram_cnn1_dout)
               );


    // ///第一层卷积无池化
    // genvar i;
    // integer j=0;
    // generate
    //     for (i = 0; i < 16; i = i + 1)
    //     begin : inst
    //         always @(posedge clk)
    //         begin
    //             if(rule_data_en)
    //             begin
    //                 if(i==0)
    //                 begin
    //                     $display("--------------%d -------------",j);
    //                     j=j+1;
    //                     $display("%d %04h  ",i,relu_array_dout[16*i+15:16*i]);
    //                 end
    //                 else
    //                 begin
    //                     $display("%d %04h  ",i,relu_array_dout[16*i+15:16*i]);
    //                 end

    //             end
    //         end
    //     end
    // endgenerate


    ////第一层卷积有池化
    genvar i;
    integer j=0;
    generate
        for (i = 0; i < 16; i = i + 1)
        begin : inst
            always @(posedge clk)
            begin
                if(sram_cnn1_wr)
                begin
                    if(i==0)
                    begin
                        $display("--------------%d -------------",j);
                        j=j+1;
                        $display("%d %04h  ",i,pooling_array_dout[16*i+15:16*i]);
                    end
                    else
                    begin
                        $display("%d %04h  ",i,pooling_array_dout[16*i+15:16*i]);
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
