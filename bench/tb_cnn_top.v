`timescale  1ns / 1ps

module tb_cnn_top;

    // cnn_top Parameters
    parameter PERIOD  = 10;


    // cnn_top Inputs
    reg   clk                                  = 0 ;
    reg   rst_n                                = 0 ;
    reg   en                                   = 0 ;

    // cnn_top Outputs



    initial
    begin
        forever
            #(PERIOD/2)  clk=~clk;
    end

    cnn_top  u_cnn_top (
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
        #(13*3*20*PERIOD);
        #(64*3*20*PERIOD);
        #(64*3*20*PERIOD);
        $finish;
    end

endmodule
