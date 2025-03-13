`default_nettype none
module hand_top (
        clk,
        rst_n,
        rx_in,
        receive_en,
        num_out,
        out_to_SCLK,
        out_to_RCLK,
        out_to_DIO
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire rx_in;
    input wire receive_en;
    output wire [3:0] num_out;

    output wire out_to_SCLK;  //!数码管接口
    output wire out_to_RCLK;  //!数码管接口
    output wire out_to_DIO;  //!数码管接口



    wire done;

    wire sram_din_wr;
    wire [9:0] sram_din_wraddr;
    wire [15:0] sram_din_din;
    wire net_en;
    wire finish;




    din_receive u_din_receive (
                    .clk       (clk),
                    .rst_n     (rst_n),
                    .rx_in     (rx_in),
                    .receive_en(receive_en),

                    .sram_wr (sram_din_wr),
                    .din_cnt (sram_din_wraddr),
                    .data_out(sram_din_din),
                    .done    (done)
                );


    delay  delay_inst (
               .clk(clk),
               .rst_n(rst_n),
               .in(done),
               .out(net_en)
           );


    net net_inst (
            .clk(clk),
            .rst_n(rst_n),
            .en(net_en),
            .sram_din_wr(sram_din_wr),
            .sram_din_wraddr(sram_din_wraddr),
            .sram_din_din(sram_din_din),
            .num_out(num_out),
            .finish(finish)
        );

    seg_driver seg_driver_0 (
                   .clk     (clk),
                   .rst_n   (rst_n),
                   .en      (1'b1),                    //默认一直使能
                   .seg_sel (8'b11110001),             //选择数码管显示
                   .seg_data({{6'b000000,sram_din_wraddr},{3{4'b0000}}, num_out}),

                   .out_to_SCLK(out_to_SCLK),
                   .out_to_RCLK(out_to_RCLK),
                   .out_to_DIO (out_to_DIO)
               );
endmodule  //hand_top
