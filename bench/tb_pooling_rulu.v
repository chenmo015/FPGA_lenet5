`timescale  1ns / 1ps

module tb_pooling_rulu;

// pooling_rulu Parameters
parameter PERIOD  = 20;


// pooling_rulu Inputs
reg   clk                                  = 0 ;
reg   rst_n                                = 1 ;
reg   en                                   = 0 ;
reg   pool_data_en                         = 0 ;
reg   [1:0]  pool_cnt_in                   = 0 ;
reg   [15:0]  pool_data_in                 = 0 ;

// pooling_rulu Outputs
wire  [15:0]  out_data                     ;
wire  valid                                ;


initial
begin
    forever #(PERIOD/2)  clk=~clk;
end

pooling_rulu  u_pooling_rulu (
    .clk                     ( clk                  ),
    .rst_n                   ( rst_n                ),
    .en                      ( en                   ),
    .pool_data_en            ( pool_data_en         ),
    .pool_cnt_in             ( pool_cnt_in   [1:0]  ),
    .pool_data_in            ( pool_data_in  [15:0] ),

    .out_data                ( out_data      [15:0] ),
    .valid                   ( valid                )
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
    #(3*PERIOD);
    pool_cnt_in=0;
    @(posedge clk);
    pool_data_en=1;
    pool_data_in=16'hfb5a;
    @(posedge clk);
    pool_data_en=0;
    #(3*PERIOD);

    pool_cnt_in=1;
    @(posedge clk);
    pool_data_en=1;
    pool_data_in=16'h0100;
    @(posedge clk);
    pool_data_en=0;
    #(3*PERIOD);

    pool_cnt_in=2;
    @(posedge clk);
    pool_data_en=1;
    pool_data_in=16'h0066;
    @(posedge clk);
    pool_data_en=0;
    #(3*PERIOD);

    pool_cnt_in=3;
    @(posedge clk);
    pool_data_en=1;
    pool_data_in=16'h0033;
    @(posedge clk);
    pool_data_en=0;
    #(3*PERIOD);

    pool_cnt_in=0;
    @(posedge clk);
    pool_data_en=1;
    pool_data_in=16'hff00;
    @(posedge clk);
    pool_data_en=0;
    #(3*PERIOD);

    pool_cnt_in=1;
    @(posedge clk);
    pool_data_en=1;
    pool_data_in=16'hfecd;
    @(posedge clk);
    pool_data_en=0;
    #(3*PERIOD);

    pool_cnt_in=2;
    @(posedge clk);
    pool_data_en=1;
    pool_data_in=16'hff9a;
    @(posedge clk);
    pool_data_en=0;
    #(3*PERIOD);

    pool_cnt_in=3;
    @(posedge clk);
    pool_data_en=1;
    pool_data_in=16'h0200;
    @(posedge clk);
    pool_data_en=0;
    #(3*PERIOD);
    $finish;
end

endmodule