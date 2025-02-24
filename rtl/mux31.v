module mux31 (
        a,
        b,
        c,
        sel,
        o
    );
    input  wire [15:0]a;
    input  wire [15:0]b;
    input  wire [15:0]c;
    input  wire [1:0]sel;
    output reg [15:0]o;
    always @(*)
    begin
        case (sel)
            2'b00:
            begin
                o=a;
            end
            2'b01:
            begin
                o=b;
            end
            2'b10:
            begin
                o=c;
            end
            default :
            begin
                o=a;
            end

        endcase
    end
endmodule //mux31
