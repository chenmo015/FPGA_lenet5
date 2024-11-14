`timescale  1ns / 1ps

module tb_test_top;

// test_top Parameters
parameter PERIOD  = 10;


// test_top Inputs
reg   clk                                  = 0 ;
reg   rst_n                                = 0 ;
reg   en                                   = 0 ;

// test_top Outputs



initial
begin
    forever #(PERIOD/2)  clk=~clk;
end


test_top  u_test_top (
    .clk                     ( clk     ),
    .rst_n                   ( rst_n   ),
    .en                      ( en      )
);

initial
begin
    rst_n=1;
    #(3*PERIOD);
    rst_n=0;
    #(2*PERIOD);
    rst_n=1;
    #(2*PERIOD);
    en=1;
    #(100*PERIOD);
    $finish;
end

endmodule