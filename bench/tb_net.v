`timescale  1ns / 1ps

module tb_net;

// top Parameters
parameter PERIOD  = 10;


// top Inputs
reg   clk                                  = 0 ;
reg   rst_n                                = 0 ;
reg   en                                   = 0 ;

// top Outputs
wire  [3:0]  num_out                 ;
wire  finish                               ;


initial
begin
    forever #(PERIOD/2)  clk=~clk;
end

net  u_net (
    .clk                     ( clk                  ),
    .rst_n                   ( rst_n                ),
    .en                      ( en                   ),

    .num_out                 ( num_out  [3:0] ),
    .finish                  ( finish               )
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
    #(13*3*20*PERIOD);
    #(64*3*20*PERIOD);
    #(64*3*20*PERIOD);
    #((256+16)*PERIOD);
    #((40000)*PERIOD);

    // #(1*PERIOD);
    // en=1;
    // #(1*PERIOD);
    // en=0;
    // #(13*3*20*PERIOD);
    // #(64*3*20*PERIOD);
    // #(64*3*20*PERIOD);
    // #((256+16)*PERIOD);
    // #((40000)*PERIOD);
    $finish;
end

endmodule