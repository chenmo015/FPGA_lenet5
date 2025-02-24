///64个并行relu模块
module relu_array (
        in,
        relu_out
    );
    input  wire [64*16-1:0]in;
    output wire [64*16-1:0]relu_out;
    genvar i;
    generate
        for (i = 0; i < 64; i = i + 1)
        begin : inst
            assign relu_out[16*i+15:16*i]=in[16*i+15]? 16'h0000:in[16*i+15:16*i];
        end
    endgenerate
    
endmodule //relu
