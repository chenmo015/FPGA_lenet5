//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 2021/04/24 19:34:46
// Design Name:
// Module Name: uart_rx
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


module uart_rx(
  input clk_fpga,
  input rst_n,
  input uart_rxd,
  output reg [7:0] rx_data,
  output reg rx_done
);

  parameter clk_freq = 48000000;
  parameter band_rate = 115200;
  localparam band_rate_cnt = clk_freq/band_rate;

  localparam IDLE = 3'b000,
             start_bit = 3'b001,
             data_bit =  3'b010;

  reg [2:0]current_state,next_state;

  reg uart_rxd_d1,uart_rxd_d2;

  always @ (posedge clk_fpga or negedge rst_n) begin
    if(~rst_n) begin
      uart_rxd_d2 <= 1'b0;
      uart_rxd_d1 <= 1'b0;
    end
    else begin
      uart_rxd_d2 <= uart_rxd_d1;
      uart_rxd_d1 <= uart_rxd;
    end
  end

  wire rx_start = (~uart_rxd_d1)&uart_rxd_d2;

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


  always @ (posedge clk_fpga or negedge rst_n) begin
    if(~rst_n)begin
      current_state <= IDLE;
    end
    else begin
      current_state <= next_state;
    end
  end


  always @(posedge clk_fpga or negedge rst_n) begin
    if(~rst_n) begin
      rx_data <= 8'd0;
      rx_done <= 1'b0;
      cnt_start <= 1'b0;
    end
    else begin
      case(next_state)
        IDLE: begin
          rx_data <= 8'd0;
          rx_done <= 1'b0;
          cnt_start <= 1'b0;
        end

        start_bit: begin
          rx_data <= 8'd0;
          rx_done <= 1'b0;
          cnt_start <= 1'b1;
        end

        data_bit: begin
          rx_done <= 1'b0;
          cnt_start <= 1'b1;
          if(cnt_num == band_rate_cnt/2) begin
            case(cnt_times)
              16'd1: rx_data[0] <= uart_rxd;
              16'd2: rx_data[1] <= uart_rxd;
              16'd3: rx_data[2] <= uart_rxd;
              16'd4: rx_data[3] <= uart_rxd;
              16'd5: rx_data[4] <= uart_rxd;
              16'd6: rx_data[5] <= uart_rxd;
              16'd7: rx_data[6] <= uart_rxd;
              16'd8: begin
                rx_data[7] <= uart_rxd;
                rx_done <= 1'b1;
                     end
            endcase
          end
        end
      endcase
    end
  end


  always @(*)begin
    if(~rst_n) begin
      next_state <= IDLE;
    end
    else
      case(current_state)
        IDLE: begin
          if(rx_start)
            next_state <= start_bit;
          else
            next_state <= IDLE;
        end
        start_bit: begin
          if(band_clk_en)
            next_state <= data_bit;
          else
            next_state <= start_bit;
        end
        data_bit: begin
          if(cnt_times == 16'd9)
            next_state <= IDLE;
          else
            next_state <= data_bit;
        end
      endcase
  end

endmodule
