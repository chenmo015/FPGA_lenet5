//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 2021/04/25 08:14:30
// Design Name:
// Module Name: uart_top
// Project Name:
// Target Devices:
// Tool Versions:
// Description:
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////
`include "had_drv.svh"
`define clk_freq  `CLK_FREQ                    //apb_clk
`ifdef SIM_ACC
  `define band_rate 3000000                    //uart sim acc
`else
  `define band_rate 115200
`endif


module uart_monitor (
  input clk_fpga,
  input rst_n,
  input tx_en,
  input [7:0] tx_data,
  input uart_rxd,
  output  tx_done,
  output  reg [7:0] led,
  output  rx_done,
  output  uart_txd,
  output [7:0] rx_data
);

  reg rx_done_d1,rx_done_d2;
  always @ (posedge clk_fpga or negedge rst_n) begin
      if(~rst_n)begin
          rx_done_d1 <= 1'b0;
          rx_done_d2 <= 1'b0;
      end
      else begin
          rx_done_d1 <= rx_done;
          rx_done_d2 <= rx_done_d1;
      end
  end

  wire rx_done_en;
  assign rx_done_en = rx_done_d1&(~rx_done_d2);


  always @ (posedge clk_fpga or negedge rst_n) begin
      if(~rst_n)begin
          led <= 8'd0;
      end
      else if(rx_done_en)
          led <= rx_data;
  end

  always@(negedge clk_fpga) begin
    if (rx_done_en)
      $write("%c", rx_data);
  end

  //uart_rx
  uart_rx #(
  .clk_freq((`clk_freq)),
  .band_rate((`band_rate))
  )
  uart_rx0(
     .clk_fpga(clk_fpga),
     .rst_n(rst_n),
     .uart_rxd(uart_rxd),
     .rx_data(rx_data),
     .rx_done(rx_done)
  );

  //uart_tx
  uart_tx #(
  .clk_freq((`clk_freq)),
  .band_rate((`band_rate))
  )
  uart_tx0(
     .clk_fpga(clk_fpga),
     .rst_n(rst_n),
     .tx_data(tx_data),
     .tx_en(tx_en),
     .uart_txd(uart_txd),
     .tx_done(tx_done)
  );
endmodule
