module sram_picture_sim (
        clk,
        en,
        addr,
        dout
    );
    input wire clk;  //!系统时钟
    input wire en;  //!高电平有效
    input wire [9:0] addr;  //!读写地址线
    output reg [15:0] dout;  //!数据输出
    reg [15:0] mem [0:28*28-1];
    initial
    begin
        $readmemh("picture.txt",mem);
    end

    always @(posedge clk)
    begin
        if (en)
        begin
            dout <= mem[addr];
        end
        else
        begin
            dout <= 0;
        end
    end
endmodule //sram_picture_sim