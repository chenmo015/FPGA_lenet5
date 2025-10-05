module mult_add (
        mult_A,
        mult_B,
        add_C,
        out_P
    );

    input wire [15:0] mult_A;
    input wire [15:0] mult_B;
    input wire [15:0] add_C;
    output wire [15:0] out_P;
	wire [47:0]PCOUT;
    xbip_multadd_0 mult_add_ip (
                       .A       (mult_A),         // input wire [15 : 0] A
                       .B       (mult_B),         // input wire [15 : 0] B
                       .C       ({{5'b0_0000},add_C,{11'b000_0000_0000}}), // input wire [31 : 0] C
                       .SUBTRACT(0),  // input wire SUBTRACT
                       .P       (out_P),     // output wire [31 : 16] P
                       .PCOUT   (PCOUT)      // output wire [47 : 0] PCOUT
                   );

    // // 加上四舍五入
    // input wire [15:0] mult_A;
    // input wire [15:0] mult_B;
    // input wire [15:0] add_C;
    // output wire [15:0] out_P;
    // wire [15:0] out_temp;
	// wire [47:0]PCOUT;
    // xbip_multadd_0 mult_add_ip (
    //                    .A       (mult_A),         // input wire [15 : 0] A
    //                    .B       (mult_B),         // input wire [15 : 0] B
    //                    .C       ({{2'b00},add_C,{14'b00_0000_0000_0000}}), // input wire [31 : 0] C
    //                    .SUBTRACT(0),  // input wire SUBTRACT
    //                    .P       (out_temp),     // output wire [31 : 16] P
    //                    .PCOUT   (PCOUT)      // output wire [47 : 0] PCOUT
    //                );
    // assign out_P=PCOUT[13]?out_temp+16'h0001:out_temp;
endmodule  //mult_add