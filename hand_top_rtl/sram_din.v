module sram_din (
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
// input wire [15 : 0] din;
// input wire rd_en;
// input wire [9 : 0] rd_addr;
// output reg [15 : 0] dout;

// reg [16-1:0] mem[0:28*28-1];
// integer     i;
// initial
// begin
//     #(30*10);
//     $readmemh("sram_din.txt",mem);
// end


// always @(posedge clk or negedge rst_n)
// begin
//     if(!rst_n)
//     begin
//         for(i= 0;i < 28*28 ; i=i+1)
//         begin
//             mem[i]<=0;
//         end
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
input wire [9 : 0] wr_addr;
input wire [15 : 0] din;
input wire rd_en;
input wire [9 : 0] rd_addr;
output wire [15 : 0] dout;

blk_mem_gen_din sram_din_ip (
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

