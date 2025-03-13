module sram_cnn1 (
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
    // input wire [$clog2(12*12)-1:0] wr_addr;
    // input wire [16*16-1 : 0] din;
    // input wire rd_en;
    // input wire [$clog2(12*12*16)-1:0] rd_addr;
    // output reg [15 : 0] dout;

    // reg [16-1:0] mem[0:12*12*16-1];
    // integer     i;
    // // initial
    // // begin
    // //     $readmemh("sram_cnn1.txt",mem);
    // // end
    // always @(posedge clk or negedge rst_n)
    // begin
    //     if(!rst_n)
    //     begin
    //         for(i= 0;i < 12*12*16 ; i=i+1)
    //         begin
    //             mem[i]<=0;
    //         end
    //     end
    //     else
    //     begin
    //         if (wr_en)
    //         begin
    //             mem[0+16*wr_addr]<=din[15:0];
    //             mem[1+16*wr_addr]<=din[31:16];
    //             mem[2+16*wr_addr]<=din[47:32];
    //             mem[3+16*wr_addr]<=din[63:48];
    //             mem[4+16*wr_addr]<=din[79:64];
    //             mem[5+16*wr_addr]<=din[95:80];
    //             mem[6+16*wr_addr]<=din[111:96];
    //             mem[7+16*wr_addr]<=din[127:112];
    //             mem[8+16*wr_addr]<=din[143:128];
    //             mem[9+16*wr_addr]<=din[159:144];
    //             mem[10+16*wr_addr]<=din[175:160];
    //             mem[11+16*wr_addr]<=din[191:176];
    //             mem[12+16*wr_addr]<=din[207:192];
    //             mem[13+16*wr_addr]<=din[223:208];
    //             mem[14+16*wr_addr]<=din[239:224];
    //             mem[15+16*wr_addr]<=din[255:240];
    //         end
    //         else
    //         begin
    //             if(rd_en)
    //             begin
    //                 dout<=mem[rd_addr];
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
    input wire [$clog2(12*12)-1:0] wr_addr;
    input wire [16*16-1 : 0] din;
    input wire rd_en;
    input wire [$clog2(12*12*16)-1:0] rd_addr;
    output wire [15 : 0] dout;

    blk_mem_gen_cnn1  sram_cnn1_ip (
                          .clka(clk),    // input wire clka
                          .wea(wr_en),      // input wire [0 : 0] wea
                          .addra(wr_addr),  // input wire [7 : 0] addra
                          .dina(din),    // input wire [255 : 0] dina
                          .clkb(clk),    // input wire clkb
                          .enb(rd_en),      // input wire enb
                          .addrb(rd_addr),  // input wire [11 : 0] addrb
                          .doutb(dout)  // output wire [15 : 0] doutb
                      );
endmodule

