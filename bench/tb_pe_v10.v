//~ `New testbench
`timescale  1ns / 1ps

module tb_pe_v10;

// pe_v10 Parameters
parameter PERIOD  = 10;


// pe_v10 Inputs
reg   clk                                  = 0 ;
reg   rst_n                                = 1 ;
reg   clear                                = 0 ;
reg   [15 : 0]  mult_a                     = 0 ;
reg   [15 : 0]  mult_b                     = 0 ;
reg   [15 : 0]  add_c                      = 0 ;
reg   sel                                  = 0 ;

// pe_v10 Outputs
wire  [15 : 0]  out                        ;


initial
begin
    forever #(PERIOD/2)  clk=~clk;
end


pe_v10  u_pe_v10 (
    .clk                     ( clk              ),
    .rst_n                   ( rst_n            ),
    .clear                   ( clear            ),
    .mult_a                  ( mult_a  [15 : 0] ),
    .mult_b                  ( mult_b  [15 : 0] ),
    .add_c                   ( add_c   [15 : 0] ),
    .sel                     ( sel              ),

    .out_p                     ( out     [15 : 0] )
);

initial
begin
    mult_a=16'h0200;
    mult_b=16'h0200;
    add_c=16'h0200;
    rst_n=1;
    #(3*PERIOD);
    rst_n=0;
    #(2*PERIOD);
    rst_n=1;
    #(2*PERIOD);
    @(posedge clk);
    clear=1;
    sel=1;
    @(posedge clk);
    clear=0;
    sel=0;
    mult_a=16'h0100;
    mult_b=16'h0100;
    add_c=16'h0000;
    @(posedge clk);
    clear=0;
    sel=0;
    mult_a=16'h0200;
    mult_b=16'h0200;
    add_c=16'h0000;
    @(posedge clk);
    clear=0;
    sel=0;
    mult_a=16'h0300;
    mult_b=16'h0300;
    add_c=16'h0000;
    @(posedge clk);
    clear=0;
    sel=0;
    mult_a=16'h0400;
    mult_b=16'h0400;
    add_c=16'h0000;
    #(10*PERIOD);
    mult_a=16'h0200;
    mult_b=16'h0200;
    add_c=16'h0100;
    rst_n=1;
    #(3*PERIOD);
    rst_n=0;
    #(2*PERIOD);
    rst_n=1;
    #(2*PERIOD);
    @(posedge clk);
    clear=1;
    #(10*PERIOD);
    $finish;
end

endmodule