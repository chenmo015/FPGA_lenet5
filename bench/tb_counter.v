`timescale  1ns / 1ps

module tb_counter;

// counter Parameters
parameter PERIOD  = 10;
parameter WIDTH   = 5;
parameter LENGTH  = 5;

// counter Inputs
reg   clk                                  = 0 ;
reg   rst_n                                = 0 ;

// counter Outputs
wire  [                     3:0]  weight_cnt ;
wire  [$clog2(WIDTH*LENGTH)-1:0]  picture_cnt ;


initial
begin
    forever #(PERIOD/2)  clk=~clk;
end

initial
begin
    #(PERIOD*2) rst_n  =  1;
end

counter #(
    .WIDTH  ( WIDTH  ),
    .LENGTH ( LENGTH ))
 u_counter (
    .clk                     ( clk                                     ),
    .rst_n                   ( rst_n                                   ),

    .weight_cnt              ( weight_cnt   [                     3:0] ),
    .picture_cnt             ( picture_cnt  [$clog2(WIDTH*LENGTH)-1:0] )
);
initial
begin
    rst_n=1;
    #(3*PERIOD);
    rst_n=0;
    #(2*PERIOD);
    rst_n=1;
    #(28*28*PERIOD);
    $finish;
end

endmodule