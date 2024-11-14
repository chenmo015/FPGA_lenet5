module tb_mult_add;

// mult_add Parameters
parameter PERIOD  = 10;


// mult_add Inputs
reg   [15:0]  mult_A                       = 0 ;
reg   [15:0]  mult_B                       = 0 ;
reg   [15:0]  add_C                        = 0 ;

// mult_add Outputs
wire  [15:0]  out_P                        ;


mult_add  u_mult_add (
    .mult_A                  ( mult_A  [15:0] ),
    .mult_B                  ( mult_B  [15:0] ),
    .add_C                   ( add_C   [15:0] ),

    .out_P                   ( out_P   [15:0] )
);

initial
begin
    mult_A=16'b00001_100_0000_0000;
    mult_B=16'b00001_100_0000_0000;
    add_C =16'b00000_000_0000_0000;
    #(PERIOD);
    mult_A=16'b00001_100_0000_0000;
    mult_B=16'b00001_100_0000_0000;
    add_C =16'b00001_100_0000_0000;
    #(PERIOD);
    mult_A=16'b11110_100_0000_0000;
    mult_B=16'b00001_100_0000_0000;
    add_C =16'b00000_000_0000_0000;
    #(PERIOD);
    mult_A=16'b11110_100_0000_0000;
    mult_B=16'b00001_100_0000_0000;
    add_C =16'b00001_100_0000_0000;
    #(PERIOD);
    mult_A=16'b00001_100_0000_0000;
    mult_B=16'b00001_100_0000_0000;
    add_C =16'b11110_100_0000_0000;
    #(PERIOD);
    mult_A=16'b10100_000_0000_0000;
    mult_B=16'b00001_100_0000_0000;
    add_C =16'b00000_000_0000_0000;
    #(PERIOD);
    mult_A=16'he0cd;
    mult_B=16'h1f33;
    add_C =16'b00000_000_0000_0000;
    #(PERIOD);
    $finish;
end

endmodule