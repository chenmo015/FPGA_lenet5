///注意该代码不可以综合（至少我是这么觉得）只是仿真用
module sram (
        clk,
        en,
        wr,
        addr,
        din,
        dout
    );

    localparam DEPTH = 48;
    localparam WIDTH = 32;

    input wire clk;  //!系统时钟
    input wire en;  //!高电平有效
    input wire wr;  //!1写0读
    input wire [$clog2(DEPTH)-1:0] addr;  //!读写地址线
    input wire [WIDTH-1:0] din;  //!数据输入
    output reg [WIDTH-1:0] dout;  //!数据输出

    reg [WIDTH-1:0] mem[0:DEPTH-1];

    initial
	begin
		$readmemh("./sram.txt",mem);
	end
    always @(posedge clk)
    begin
        if (en)
        begin
            if (wr)
            begin
                mem[addr] <= din;
            end
            else
            begin
                dout <= mem[addr];
            end
        end
        else
        begin
            dout <= 0;
        end
    end
endmodule
