//测试用就先不用输出了,为了测试一下单层能不能跑
module test_top (
        clk,
        rst_n,
        en
    );
    input wire clk;  //!系统时钟
    input wire rst_n;  //!复位
    input wire en;  //!高电平有效

    wire [              3:0] weight_addr_offset;
    wire [$clog2(28*28)-1:0] picture_addr_offset;
    wire                     valid;

    wire [             15:0] picture_dout;
    wire [        32*16-1:0] weight_dout;
    wire [        32*16-1:0] bias_dout;
    wire [              3:0] base_cnt;

    wire [             15:0] temp_out;

    counter_temp u_counter_temp (
                     .clk          (clk),
                     .rst_n        (rst_n),
                     .en           (en),
                     .target_length(14),
                     .target_width (14),

                     .weight_addr_offset (weight_addr_offset[3:0]),
                     .picture_addr_offset(picture_addr_offset[$clog2(28*28)-1:0]),
                     .base_cnt(base_cnt[3:0]),
                     .valid              (valid)
                 );
    sram_picture_sim u_sram_picture_sim (
                         .clk (clk),
                         .en  (en),
                         .addr(picture_addr_offset[$clog2(28*28)-1:0]),

                         .dout(picture_dout[15:0])
                     );


    sram_weight_sim u_sram_weight_sim (
                        .clk (clk),
                        .en  ({32{en}}),
                        .addr({32{weight_addr_offset[3:0]}}),

                        .dout(weight_dout[32*16-1:0])
                    );
    sram_bias_sim u_sram_bias_sim (
                      .clk(clk),
                      .en (en && (base_cnt == 0)),

                      .dout(bias_dout[32*16-1:0])
                  );



    pe_v10 u_pe_v10 (
               .clk   (clk),
               .rst_n (rst_n),
               .clear (en && (base_cnt == 0)),
               .mult_a(picture_dout[15:0]),
               .mult_b(weight_dout[15:0]),
               .add_c (bias_dout[15:0]),
               .sel   (en && (base_cnt == 1)),

               .out_p(temp_out[15 : 0])
           );



    always @(posedge clk )
    begin
        if(en && (base_cnt == 0))
        begin
            $display("%h",temp_out[15 : 0]);
        end
    end
endmodule  //test_top
