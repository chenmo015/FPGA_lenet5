//仿真用的16*20_128
module sram_cnn2 (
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
    input wire [5 : 0] wr_addr;
    input wire [16*64-1 : 0] din;
    input wire rd_en;
    input wire [$clog2(20*128)-1:0] rd_addr;
    output reg [15 : 0] dout;

    reg [16-1:0] mem[0:128*20-1];
    integer     i;
    // initial
    // begin
    //     #(15*20);
    //     $readmemh("sram_cnn2.txt",mem);
    // end
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n)
        begin
            for(i= 0;i < 20*128 ; i=i+1)
            begin
                mem[i]<=0;
            end
        end
        else
        begin
            if (wr_en)
            begin
                mem[0+64*wr_addr]<=din[15:0];
                mem[1+64*wr_addr]<=din[31:16];
                mem[2+64*wr_addr]<=din[47:32];
                mem[3+64*wr_addr]<=din[63:48];
                mem[4+64*wr_addr]<=din[79:64];
                mem[5+64*wr_addr]<=din[95:80];
                mem[6+64*wr_addr]<=din[111:96];
                mem[7+64*wr_addr]<=din[127:112];
                mem[8+64*wr_addr]<=din[143:128];
                mem[9+64*wr_addr]<=din[159:144];
                mem[10+64*wr_addr]<=din[175:160];
                mem[11+64*wr_addr]<=din[191:176];
                mem[12+64*wr_addr]<=din[207:192];
                mem[13+64*wr_addr]<=din[223:208];
                mem[14+64*wr_addr]<=din[239:224];
                mem[15+64*wr_addr]<=din[255:240];
                mem[16+64*wr_addr]<=din[271:256];
                mem[17+64*wr_addr]<=din[287:272];
                mem[18+64*wr_addr]<=din[303:288];
                mem[19+64*wr_addr]<=din[319:304];
                mem[20+64*wr_addr]<=din[335:320];
                mem[21+64*wr_addr]<=din[351:336];
                mem[22+64*wr_addr]<=din[367:352];
                mem[23+64*wr_addr]<=din[383:368];
                mem[24+64*wr_addr]<=din[399:384];
                mem[25+64*wr_addr]<=din[415:400];
                mem[26+64*wr_addr]<=din[431:416];
                mem[27+64*wr_addr]<=din[447:432];
                mem[28+64*wr_addr]<=din[463:448];
                mem[29+64*wr_addr]<=din[479:464];
                mem[30+64*wr_addr]<=din[495:480];
                mem[31+64*wr_addr]<=din[511:496];
                mem[32+64*wr_addr]<=din[527:512];
                mem[33+64*wr_addr]<=din[543:528];
                mem[34+64*wr_addr]<=din[559:544];
                mem[35+64*wr_addr]<=din[575:560];
                mem[36+64*wr_addr]<=din[591:576];
                mem[37+64*wr_addr]<=din[607:592];
                mem[38+64*wr_addr]<=din[623:608];
                mem[39+64*wr_addr]<=din[639:624];
                mem[40+64*wr_addr]<=din[655:640];
                mem[41+64*wr_addr]<=din[671:656];
                mem[42+64*wr_addr]<=din[687:672];
                mem[43+64*wr_addr]<=din[703:688];
                mem[44+64*wr_addr]<=din[719:704];
                mem[45+64*wr_addr]<=din[735:720];
                mem[46+64*wr_addr]<=din[751:736];
                mem[47+64*wr_addr]<=din[767:752];
                mem[48+64*wr_addr]<=din[783:768];
                mem[49+64*wr_addr]<=din[799:784];
                mem[50+64*wr_addr]<=din[815:800];
                mem[51+64*wr_addr]<=din[831:816];
                mem[52+64*wr_addr]<=din[847:832];
                mem[53+64*wr_addr]<=din[863:848];
                mem[54+64*wr_addr]<=din[879:864];
                mem[55+64*wr_addr]<=din[895:880];
                mem[56+64*wr_addr]<=din[911:896];
                mem[57+64*wr_addr]<=din[927:912];
                mem[58+64*wr_addr]<=din[943:928];
                mem[59+64*wr_addr]<=din[959:944];
                mem[60+64*wr_addr]<=din[975:960];
                mem[61+64*wr_addr]<=din[991:976];
                mem[62+64*wr_addr]<=din[1007:992];
                mem[63+64*wr_addr]<=din[1023:1008];
            end
            else
            begin
                if(rd_en)
                begin
                    dout<=mem[rd_addr];
                end
                else
                begin
                    dout<=0;
                end
            end
        end
    end
endmodule

