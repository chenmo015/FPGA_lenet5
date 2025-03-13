//~ `New testbench
`timescale  1ns / 1ps

module tb_hand_top;

// hand_top Parameters
parameter PERIOD     = 10    ;
parameter KEY_DELAY  = 999999;

// hand_top Inputs
reg   clk                                  = 0 ;
reg   rst_n                                = 0 ;
reg   key_en                               = 0 ;

// hand_top Outputs
wire  out_to_SCLK                          ;
wire  out_to_RCLK                          ;
wire  out_to_DIO                           ;


initial
begin
    forever #(PERIOD/2)  clk=~clk;
end



hand_top  hand_top_inst (
    .clk(clk),
    .rst_n(rst_n),
    .key_en(key_en),
    .out_to_SCLK(out_to_SCLK),
    .out_to_RCLK(out_to_RCLK),
    .out_to_DIO(out_to_DIO)
  );

initial
begin
    rst_n  = 1;
    #(3*PERIOD);
    rst_n=0;
    #(3*PERIOD);
    rst_n  = 1;
    #(3*PERIOD);
    #(1*PERIOD);
    key_en=1;
    #(1*PERIOD);
    key_en=0;
    #(13*3*20*PERIOD);
    #(64*3*20*PERIOD);
    #(64*3*20*PERIOD);
    #((256+16)*PERIOD);
    $finish;
    $finish;
end

endmodule



