module sram_weight (
        clk,
        rst_n,
        wr_en,
        wr_addr,
        din,
        rd_en,
        rd_addr,
        dout
    );
    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire wr_en;
    input wire [15:0] wr_addr;
    input wire [31:0] din;
    input wire rd_en;
    input wire [10:0] rd_addr;
    output wire [64*16-1 : 0] dout;


    blk_mem_gen_weight sram_weight_ip (
                           .clka (clk),  // input wire clka
                           .wea  (wr_en),  // input wire [0 : 0] wea
                           .addra(wr_addr),  // input wire [15 : 0] addra
                           .dina (din),  // input wire [31 : 0] dina
                           .clkb (clk),  // input wire clkb
                           .enb  (rd_en),  // input wire enb
                           .addrb(rd_addr),  // input wire [10 : 0] addrb
                           .doutb(dout) // output wire [1023 : 0] doutb
                       );

endmodule //sram_weight
