module mux21 (
        a,
        b,
        sel,
        o
    );
    input wire [15:0] a;
    input wire [15:0] b;
    input wire sel;
    output wire [15:0] o;
    assign o = sel ? b : a;
endmodule  //mux21
