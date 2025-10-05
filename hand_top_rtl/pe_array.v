module pe_array (
        clk,
        rst_n,
        clear,
        mult_a,
        mult_b,
        add_c,
        sel,
        out_p
    );
    input wire clk;
    input wire rst_n;
    input wire  clear;
    input wire [16-1 : 0] mult_a;
    input wire [16*16-1 : 0] mult_b;
    input wire [16*16-1 : 0] add_c;
    
    input wire  sel;
    output wire [16*16-1 : 0] out_p;

    //verilog  for是对逻辑的复制
    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1)
        begin : inst
            pe_v10 u_pe_v10 (
                       .clk   (clk),
                       .rst_n (rst_n),
                       .clear (clear),
                       .mult_a(mult_a[16-1 : 0]),
                       .mult_b(mult_b[16*i+16-1 : 16*i]),
                       .add_c (add_c[16*i+16-1 : 16*i]),
                       .sel   (sel),

                       .out_p(out_p[16*i+16-1 : 16*i])
                   );
        end
    endgenerate
endmodule  //pe_array
