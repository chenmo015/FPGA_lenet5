`timescale  1ns / 1ps

module tb_counter_temp;

// counter_temp Parameters
parameter PERIOD  = 10;


// counter_temp Inputs
reg   clk                                  = 0 ;
reg   rst_n                                = 0 ;
reg   en                                   = 0 ;
reg   [3:0]  target_length                 = 7 ;
reg   [3:0]  target_width                  = 7 ;

// counter_temp Outputs
wire  [3:0]  weight_addr_offset            ;
wire  [$clog2(28*28)-1:0]  picture_addr_offset ;
wire  valid                                ;


initial
begin
    forever #(PERIOD/2)  clk=~clk;
end


counter_temp  u_counter_temp (
    .clk                     ( clk                                      ),
    .rst_n                   ( rst_n                                    ),
    .en                      ( en                                       ),
    .target_length           ( target_length        [3:0]               ),
    .target_width            ( target_width         [3:0]               ),

    .weight_addr_offset      ( weight_addr_offset   [3:0]               ),
    .picture_addr_offset     ( picture_addr_offset  [$clog2(28*28)-1:0] ),
    .valid                   ( valid                                    )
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
    $finish;
end

endmodule