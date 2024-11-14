
///为第一层卷积层测试用后面回换成sramip
module sram_weight_sim (
        clk,
        en,
        addr,
        dout
    );
    input wire clk;  //!系统时钟
    input wire [31:0]en;  //!高电平有效
    input wire [32*4-1:0] addr;  //!读写地址线
    output reg [32*16-1:0] dout;  //!数据输出
    reg [15:0] mem [0:32*16-1];
    initial
    begin
        $readmemh("weight_sram.txt",mem);
    end
    always @(posedge clk)
    begin
        dout[15:0] <= en[0]? mem[0+addr[3:0]] : 0;
        dout[31:16] <= en[1]? mem[16+addr[7:4]] : 0;
        dout[47:32] <= en[2]? mem[32+addr[11:8]] : 0;
        dout[63:48] <= en[3]? mem[48+addr[15:12]] : 0;
        dout[79:64] <= en[4]? mem[64+addr[19:16]] : 0;
        dout[95:80] <= en[5]? mem[80+addr[23:20]] : 0;
        dout[111:96] <= en[6]? mem[96+addr[27:24]] : 0;
        dout[127:112] <= en[7]? mem[112+addr[31:28]] : 0;
        dout[143:128] <= en[8]? mem[128+addr[35:32]] : 0;
        dout[159:144] <= en[9]? mem[144+addr[39:36]] : 0;
        dout[175:160] <= en[10]? mem[160+addr[43:40]] : 0;
        dout[191:176] <= en[11]? mem[176+addr[47:44]] : 0;
        dout[207:192] <= en[12]? mem[192+addr[51:48]] : 0;
        dout[223:208] <= en[13]? mem[208+addr[55:52]] : 0;
        dout[239:224] <= en[14]? mem[224+addr[59:56]] : 0;
        dout[255:240] <= en[15]? mem[240+addr[63:60]] : 0;
        dout[271:256] <= en[16]? mem[256+addr[67:64]] : 0;
        dout[287:272] <= en[17]? mem[272+addr[71:68]] : 0;
        dout[303:288] <= en[18]? mem[288+addr[75:72]] : 0;
        dout[319:304] <= en[19]? mem[304+addr[79:76]] : 0;
        dout[335:320] <= en[20]? mem[320+addr[83:80]] : 0;
        dout[351:336] <= en[21]? mem[336+addr[87:84]] : 0;
        dout[367:352] <= en[22]? mem[352+addr[91:88]] : 0;
        dout[383:368] <= en[23]? mem[368+addr[95:92]] : 0;
        dout[399:384] <= en[24]? mem[384+addr[99:96]] : 0;
        dout[415:400] <= en[25]? mem[400+addr[103:100]] : 0;
        dout[431:416] <= en[26]? mem[416+addr[107:104]] : 0;
        dout[447:432] <= en[27]? mem[432+addr[111:108]] : 0;
        dout[463:448] <= en[28]? mem[448+addr[115:112]] : 0;
        dout[479:464] <= en[29]? mem[464+addr[119:116]] : 0;
        dout[495:480] <= en[30]? mem[480+addr[123:120]] : 0;
        dout[511:496] <= en[31]? mem[496+addr[127:124]] : 0;
    end
endmodule //sram_weight_sim
