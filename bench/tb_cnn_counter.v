//~ `New testbench
`timescale  1ns / 1ps

module tb_cnn_counter;

// cnn_counter Parameters
parameter PERIOD  = 10;


// cnn_counter Inputs
reg   clk                                  = 0 ;
reg   rst_n                                = 0 ;
reg   en                                   = 0 ;
reg   [4:0]  in_channels                   = 0 ;
reg   [4:0]  target_height_width           = 0 ;

// cnn_counter Outputs
wire  [$clog2(5*5*16)-1:0]  weight_addr_offset ;
wire  [$clog2(12*12*16)-1:0]  picture_addr_offset ;
wire  period_finish                        ;
wire  finish                               ;


initial
begin
    forever #(PERIOD/2)  clk=~clk;
end


cnn_counter  u_cnn_counter (
    .clk                     ( clk                                         ),
    .rst_n                   ( rst_n                                       ),
    .en                      ( en                                          ),
    .in_channels             ( in_channels          [4:0]                  ),
    .target_height_width     ( target_height_width  [4:0]                  ),

    .weight_addr_offset      ( weight_addr_offset   [$clog2(5*5*16)-1:0]   ),
    .picture_addr_offset     ( picture_addr_offset  [$clog2(12*12*16)-1:0] ),
    .period_finish           ( period_finish                               ),
    .finish                  ( finish                                      )
);

    initial
    begin
        // rst_n = 1;
        // #(3 * PERIOD);
        // rst_n = 0;
        // #(2 * PERIOD);
        // rst_n = 1;
        // #(3 * PERIOD);
        // target_length_width = 12;
        // picture_height = 1;
        // #(1 * PERIOD);
        // en = 1;
        // #(25 * 24 * PERIOD);

        rst_n = 1;
        #(3 * PERIOD);
        rst_n = 0;
        #(2 * PERIOD);
        rst_n = 1;
        #(3 * PERIOD);
        target_height_width = 4;
        in_channels = 16;
        #(1 * PERIOD);
        en = 1;
        #(25 * 24 * PERIOD);
        $finish;
    end

endmodule
