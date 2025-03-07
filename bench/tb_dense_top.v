//~ `New testbench
`timescale  1ns / 1ps

module tb_dense_top;

// dense_top Parameters
parameter PERIOD  = 10;


// dense_top Inputs
reg   clk                                  = 0 ;
reg   rst_n                                = 0 ;
reg   en                                   = 0 ;

// dense_top Outputs



initial
begin
    forever #(PERIOD/2)  clk=~clk;
end


dense_top  u_dense_top (
    .clk                     ( clk     ),
    .rst_n                   ( rst_n   ),
    .en                      ( en      )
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
    en=1;
    #(1*PERIOD);
    en=0;
    #((256+16)*PERIOD);
    $finish;
end

endmodule