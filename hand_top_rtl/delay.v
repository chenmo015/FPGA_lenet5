module delay (
        clk,
        rst_n,
        in,
        out
    );
    input  wire clk;
    input  wire rst_n;
    input  wire  in;
    output reg out;

    reg temp1;
    reg temp2;
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            temp1<=0;
            temp2<=0;
            out<=0;
        end
        else begin
            temp1<=in;
            temp2<=temp1;
            out<=temp2;
        end
    end
endmodule //delay
