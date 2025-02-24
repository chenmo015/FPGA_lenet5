module sram_bias (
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
    input wire [8:0] wr_addr;
    input wire [32-1:0] din;
    input wire rd_en;
    input wire [3:0] rd_addr;
    output wire [64*16-1: 0] dout;


    blk_mem_gen_bias sram_bias_ip (
                         .clka (clk),
                         .wea  (wr_en),
                         .addra(wr_addr),
                         .dina (din),
                         .clkb (clk),
                         .enb  (rd_en),
                         .addrb(rd_addr),
                         .doutb(dout)
                     );
endmodule //sram_bias
