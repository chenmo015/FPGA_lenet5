`timescale  1ns / 1ps

module tb_sram;

// sram Parameters
parameter PERIOD  = 20;
localparam DEPTH = 48;
localparam WIDTH = 32;

// sram Inputs
reg   clk                                  = 0 ;
reg   en                                   = 0 ;
reg   wr                                   = 0 ;
reg   [$clog2(DEPTH)-1:0]  addr            = 0 ;
reg   [WIDTH-1:0]  din                     = 0 ;

// sram Outputs
wire  [WIDTH-1:0]  dout                    ;


initial
begin
    forever #(PERIOD/2)  clk=~clk;
end


sram  u_sram (
    .clk                     ( clk                       ),
    .en                      ( en                        ),
    .wr                      ( wr                        ),
    .addr                    ( addr  [$clog2(DEPTH)-1:0] ),
    .din                     ( din   [WIDTH-1:0]         ),

    .dout                    ( dout  [WIDTH-1:0]         )
);

initial
begin
    #(PERIOD*10);
    addr=0;
    @(posedge clk);
        en=1;
        wr=0;
    @(posedge clk);
    en=0;
    #(PERIOD*10);
    addr=5;
    @(posedge clk);
        en=1;
        wr=0;
    @(posedge clk);
    en=0;
    #(PERIOD*10);
    #(PERIOD*10);
    addr=26;
    @(posedge clk);
        en=1;
        wr=1;
        din=6;
    @(posedge clk);   
    en=0;
    #(PERIOD*10);
    addr=29;
    @(posedge clk);
        en=1;
        wr=1;
        din=19;
    @(posedge clk);   
    en=0;
    #(PERIOD*10);
    #(PERIOD*10);
    $finish;
end

endmodule