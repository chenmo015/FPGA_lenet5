//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 2021/04/24 22:44:50
// Design Name:
// Module Name: uart_tx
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


module uart_tx(
  input clk_fpga,
  input rst_n,
  input [7:0] tx_data,
  input tx_en,

  output reg uart_txd,
  output reg tx_done
);

  parameter clk_freq = 48000000;
  parameter band_rate = 115200;
  localparam band_rate_cnt = clk_freq/band_rate;

  localparam IDLE = 3'b000,
             start_bit = 3'b001,
             data_bit =  3'b010,
             stop_bit =  3'b011;

  reg tx_en_d1,tx_en_d2;

  always @ (posedge clk_fpga or negedge rst_n) begin
    if(~rst_n) begin
      tx_en_d2 <= 1'b0;
      tx_en_d1 <= 1'b0;
    end
    else begin
      tx_en_d2 <= tx_en_d1;
      tx_en_d1 <= tx_en;
    end
  end

  wire tx_start = tx_en_d1&(~tx_en_d2);

  reg cnt_start;
  reg [15:0]cnt_num;
  reg [15:0]cnt_times;
  reg band_clk_en;

  always @ (posedge clk_fpga or negedge rst_n) begin
    if(~rst_n)begin
      cnt_num <= 16'd0;
      band_clk_en <= 1'b0;
      cnt_times <= 16'd0;
    end
    else begin
      if(cnt_start)begin
        if(cnt_num == band_rate_cnt - 1'd1) begin
          band_clk_en <= 1'b1;
          cnt_num <= 16'd0;
          cnt_times <= cnt_times + 1'b1;
        end
        else begin
          cnt_num <= cnt_num + 1'b1;
          band_clk_en <= 1'b0;
        end
      end
      else begin
        cnt_num <= 16'd0;
        band_clk_en <= 1'b0;
        cnt_times <= 16'd0;
      end
    end
  end

  reg [2:0]current_state,next_state;
  reg [7:0] tx_data_r;

  always @ (posedge clk_fpga or negedge rst_n) begin
    if(~rst_n) begin
      current_state <= IDLE;
    end
    else begin
      current_state <= next_state;
    end
  end

  always @(posedge clk_fpga or negedge rst_n) begin
    if(~rst_n)begin
      cnt_start <= 1'b0;
      uart_txd  <= 1'b1;
      tx_done   <= 1'b0;
      tx_data_r <= 8'd0;
    end
    else begin
      case(next_state)
        IDLE: begin
          cnt_start <= 1'b0;
          uart_txd <= 1'b1;
          tx_done <= 1'b0;
          tx_data_r <= 8'd0;
          tx_data_r <= tx_data;
        end
        start_bit: begin
          cnt_start <= 1'b1;
          uart_txd <= 1'b0;
          tx_done <= 1'b0;
          tx_data_r <= tx_data_r;
        end
        data_bit: begin
          tx_data_r <= tx_data_r;
          cnt_start <= 1'b1;
          tx_done <= 1'b0;
          case(cnt_times)
            16'd1: uart_txd <= tx_data_r[0];
            16'd2: uart_txd <= tx_data_r[1];
            16'd3: uart_txd <= tx_data_r[2];
            16'd4: uart_txd <= tx_data_r[3];
            16'd5: uart_txd <= tx_data_r[4];
            16'd6: uart_txd <= tx_data_r[5];
            16'd7: uart_txd <= tx_data_r[6];
            16'd8: uart_txd <= tx_data_r[7];
          endcase
        end
        stop_bit: begin
          tx_done <= 1'b1;
          cnt_start <= 1'b1;
          uart_txd <= 1'b1;
        end
      endcase
    end
  end

  always @(*) begin
    if(~rst_n) begin
      next_state <= IDLE;
    end
    else begin
      case(current_state)
        IDLE:begin
          if(tx_start)
            next_state <= start_bit;
          else
            next_state <= IDLE;
        end
        start_bit:begin
          if(band_clk_en)
            next_state <= data_bit;
          else
            next_state <= start_bit;
        end
        data_bit:begin
          if(cnt_times == 16'd9)
            next_state <= stop_bit;
          else
            next_state <= data_bit;
        end
        stop_bit: begin
          if(cnt_times == 16'd10)
            next_state <= IDLE;
          else
            next_state <= stop_bit;
        end
      endcase
    end
  end



endmodule
