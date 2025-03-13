//仿真用的16*20_64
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
    // input wire clk;  //!主时钟
    // input wire rst_n;  //!复位
    // input wire wr_en;
    // input wire [9 : 0] wr_addr;
    // input wire [16-1 : 0] din;
    // input wire rd_en;
    // input wire [1:0] rd_addr;
    // output reg [16*16-1 : 0] dout;

    // reg [16-1:0] mem[0:4*16-1];
    // // integer     i;
    // // initial
    // // begin
    // //     #(30*10);
    // //     $readmemh("sram_bias.txt",mem);
    // // end
    // always @(posedge clk or negedge rst_n)
    // begin
    //     if(!rst_n)
    //     begin
    //         $readmemh("sram_bias.txt",mem);
    //     end
    //     else
    //     begin
    //         if (wr_en)
    //         begin
    //             mem[wr_addr]<=din[15:0];
    //         end
    //         else
    //         begin
    //             if(rd_en)
    //             begin
    //                 dout[15:0]<=mem[16*rd_addr+0];
    //                 dout[31:16]<=mem[16*rd_addr+1];
    //                 dout[47:32]<=mem[16*rd_addr+2];
    //                 dout[63:48]<=mem[16*rd_addr+3];
    //                 dout[79:64]<=mem[16*rd_addr+4];
    //                 dout[95:80]<=mem[16*rd_addr+5];
    //                 dout[111:96]<=mem[16*rd_addr+6];
    //                 dout[127:112]<=mem[16*rd_addr+7];
    //                 dout[143:128]<=mem[16*rd_addr+8];
    //                 dout[159:144]<=mem[16*rd_addr+9];
    //                 dout[175:160]<=mem[16*rd_addr+10];
    //                 dout[191:176]<=mem[16*rd_addr+11];
    //                 dout[207:192]<=mem[16*rd_addr+12];
    //                 dout[223:208]<=mem[16*rd_addr+13];
    //                 dout[239:224]<=mem[16*rd_addr+14];
    //                 dout[255:240]<=mem[16*rd_addr+15];
    //             end
    //             else
    //             begin
    //                 dout<=0;
    //             end
    //         end
    //     end
    // end


    input wire clk;  //!主时钟
    input wire rst_n;  //!复位
    input wire wr_en;
    input wire [5 : 0] wr_addr;
    input wire [16-1 : 0] din;
    input wire rd_en;
    input wire [1:0] rd_addr;
    output wire [16*16-1 : 0] dout;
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
endmodule

