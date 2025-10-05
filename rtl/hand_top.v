`default_nettype none
module hand_top (
        clk,
        rst_n,
        rx_in,
        receive_en,
        num_out,
        out_to_SCLK,
        out_to_RCLK,
        out_to_DIO,
        tx_out
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire rx_in;
    input wire receive_en;
    output wire [3:0] num_out;

    output wire out_to_SCLK;  //!数码管接口
    output wire out_to_RCLK;  //!数码管接口
    output wire out_to_DIO;  //!数码管接口

    output wire tx_out;     //串口传回
    wire [7:0]ASCLL_data;   //将识别的数据转换成ASCLL码的形式

    wire done;

    wire sram_din_wr;
    wire [9:0] sram_din_wraddr;
    wire [15:0] sram_din_din;
    wire net_en;
    wire finish;

    // wire locked;

    // clk_wiz_0 instance_name (
    //             // Clock out ports
    //             .clk_out1(clk),     // output clk_out1
    //             // Status and control signals
    //             .reset   (~rst_n),  // input reset
    //             .locked  (locked),  // output locked
    //             // Clock in ports
    //             .clk_in1 (clk_in)   // input clk_in1
    //           );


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


    delay delay_inst (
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
                   .en      (1'b1),                                                  //默认一直使能
                   .seg_sel (8'b11110001),                                           //选择数码管显示
                   .seg_data({{6'b000000, sram_din_wraddr}, {3{4'b0000}}, num_out}),

                   .out_to_SCLK(out_to_SCLK),
                   .out_to_RCLK(out_to_RCLK),
                   .out_to_DIO (out_to_DIO)
               );

    //将识别的数据转换成ASCLL码的形式
    ASCLL_transmit ASCLL_transmit (
                      .data_in (num_out),
                      .data_out(ASCLL_data)
                  );


    //将识别到的数据用串口传送回来
    uart_tx #(
                .CLK_FRE     (50),
                .DATA_WIDTH  (8),
                .PARITY_ON   (0),
                .PARITY_TYPE (0),
                .BAUD_RATE   (50000)
            )uart_tx_0 (
                .clk         (clk),         
                .rst_n       (rst_n),       
                .data_in     (ASCLL_data),     
                .data_valid  (finish),  
                .o_tx        (tx_out),        
                .done        ()        
            );
endmodule  //hand_top
