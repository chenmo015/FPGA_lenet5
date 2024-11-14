module sram_bias_sim (
        clk,
        en,
        dout
    );
    input wire clk;  //!系统时钟
    input wire en;  //!高电平有效
    output reg [32*16-1:0] dout;  //!数据输出
    reg [32*16-1:0] mem[0:1];
    initial
    begin
        $readmemh("bias_sram.txt",mem);
    end
    always @(posedge clk)
    begin
        if (en)
        begin
            dout <= mem[0];
        end
        else
        begin
            dout <= 0;
        end
    end
endmodule //sram_bias_sim
