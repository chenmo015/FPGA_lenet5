//运算单元如果将来改成芯片将里面的dsp ip换掉就行了
//2024-11-7修改了运算逻辑注意
module pe_v10 (
        clk,
        rst_n,
        clear,
        mult_a,
        mult_b,
        add_c,
        sel,
        out_p
    );
    input  wire clk;
    input  wire rst_n;
    input  wire clear;
    input wire [15 : 0] mult_a;
    input wire [15 : 0] mult_b;
    input wire [15 : 0] add_c;
    input  wire sel;
    output reg [15 : 0] out_p;
    wire [15:0]out_temp;
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n)
        begin
            out_p<=0;
        end
        else
        begin
            if(clear)
            begin
                out_p<=0;
            end
            else
            begin
                out_p<=out_temp;
            end
        end
    end

    mult_add  u_mult_add (
                  .mult_A                  ( mult_a  [15:0] ),
                  .mult_B                  ( mult_b  [15:0] ),
                  .add_C                   ( sel?add_c[15:0]: out_p[15:0]),

                  .out_P                   ( out_temp   [15:0] )
              );

endmodule //pe_v10
