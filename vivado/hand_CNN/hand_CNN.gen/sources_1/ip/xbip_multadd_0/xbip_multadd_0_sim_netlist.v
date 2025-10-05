// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Tue Mar 11 15:40:09 2025
// Host        : su54 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top xbip_multadd_0 -prefix
//               xbip_multadd_0_ xbip_multadd_0_sim_netlist.v
// Design      : xbip_multadd_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tlfgg484-2L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "xbip_multadd_0,xbip_multadd_v3_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "xbip_multadd_v3_0_17,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module xbip_multadd_0
   (A,
    B,
    C,
    SUBTRACT,
    P,
    PCOUT);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [15:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [15:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 c_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME c_intf, LAYERED_METADATA undef" *) input [31:0]C;
  (* x_interface_info = "xilinx.com:signal:data:1.0 subtract_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME subtract_intf, LAYERED_METADATA undef" *) input SUBTRACT;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [26:11]P;
  (* x_interface_info = "xilinx.com:signal:data:1.0 pcout_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME pcout_intf, LAYERED_METADATA undef" *) output [47:0]PCOUT;

  wire [15:0]A;
  wire [15:0]B;
  wire [31:0]C;
  wire [26:11]P;
  wire [47:0]PCOUT;
  wire SUBTRACT;

  (* C_AB_LATENCY = "0" *) 
  (* C_A_TYPE = "0" *) 
  (* C_A_WIDTH = "16" *) 
  (* C_B_TYPE = "0" *) 
  (* C_B_WIDTH = "16" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_C_LATENCY = "0" *) 
  (* C_C_TYPE = "0" *) 
  (* C_C_WIDTH = "32" *) 
  (* C_OUT_HIGH = "26" *) 
  (* C_OUT_LOW = "11" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_USE_PCIN = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "artix7l" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  xbip_multadd_0_xbip_multadd_v3_0_17 U0
       (.A(A),
        .B(B),
        .C(C),
        .CE(1'b0),
        .CLK(1'b0),
        .P(P),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(PCOUT),
        .SCLR(1'b0),
        .SUBTRACT(SUBTRACT));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
LNjLiUvGjQo9HBfqDNWWIZbk/V2M439qoJBQl0SYYuDAnD315p1xDbkm+DB5xejn4HMOBc8Uo463
8/lv7uCGaVa1VMHSvdtDepayxwWLxwDdnwUJ6oZXe+IdrT3G+176hKuFBVrjx3Sy9ACiTAZpByRV
bGZepgZ9Y4ket76x2c8=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
AQgTNXQnH4gbFTTobCrB+Aq9sb/lV39PmSXbTjT5kM1hFpMpvubRy/VI7AYVLi9JEGrZmV5vTmna
jzjZbXu6QffOtWVjunsGDtMIcV+uPC78sK/nX335E8iSJU9AUfRpRxyrxTzAC27ARElTc6Hzs7yi
Y1ERWcHgnbV5+fP6pLmactRPcUom0w9ZmeTbncwZtuHkbEcUTCdA8yjW5nAFxbe7KNOtKu0XO2RE
yaTsgj52KdGJfj3iaF3As6q2NGbzEHM5qLxUoiJse93ze+dyavhyeEGUCxVYVH/nYqW7In6F5SW1
4cERBUOGo6n2sdkIR4E18fI5oCebHELw9acp+w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VjU6OXd2yepjjNYzNVzrCsWJ+4WF0zqCZK2sV+cnAttpfm3wKxcRcrLelFDeLtJMcqWyYvPDn09L
R9yE24QHxHM+5/Hz6Ov0YWWeM08iNt9FFLsUzjEL0kJlJxKffF9FfXboR/AU2c4XT5sgWTMWeATb
/RKYcHclPr1CYIa6lks=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GCWjaWAR/eO3SzcnuUcxDMGs4AaGLxbELCzE7wqfyfqAGUZe+/RdOHfladT3v2yJuilAsPyJBtIm
OseRdrwxvxt+GUUfS7IYh79OLQKZoZuYjk68WjJ3RasXSS/17P8dWV8dNcjDsy/PWTPSdWOh0W0V
RQSOT+B3QBaCFpWRQ0VK5YW9uCosqrIpYMoNIIrazx2ee0ln5MLCECXqWgIXpUMvlsF1pFQWL2uD
TOhWZuMD7fY9PgXhz8+Osg/GPljNv3qx6dR4h67QqF2SQHhDfVGoU44s+6T38ORRBR6y8hvs7a8U
mZ+MPpGXq1Bih2rdQtiOEKF3wLu1Df/c6pWWtw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
2dNpfGKleqzDkjrhBmYIF7fWVs6KJQsQ7Ru0oWvmEOBz5v4PfH5kiEcir8OrBWPs2gZ4UOa76kou
6moNHONbfFoo1AvKDIF6IcUPInqLhZ+PkruMvUeUT03+d1aVWaVgnxESVP8rHlRPJsh55+sgGABD
fbr513FPv2ltm+ajk/pjNSVEi3cMj5ugh7eMlWN/5bX9SD/HPIKvrtAsG0jJEUnFfqlXSqWDfeH0
f68UGnyjPV0ThoZ7SvhjAbeZuNk2maCN4sjG04f7V52vB+0C9u3Ob/lvO5RRQZrXtDXUEg4dHHke
riUa+JanzXsmNsvKkC1vYWZjQWkr39ptkB2U4w==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
I/LAQuH2LZxFxRStrg8puwS8zchgJ+ynfumiHkzPO0VolrnfT87teSOTk+8DxvdYrosIZNUtLLAW
Hpdk0COFsWiofUUI9WUTMUbDoxusYD8GOcFIWJjX33BR2KGFxTMSYxFToH+7bYq0YUrCpag1zJQM
rga2xlXn/K1tKbhRx0dQw70cmfAWFdQ5Vb3+DZjj8+0fxatYSjcCXyVi8zgWCQYKT+uOugvW6Toy
6ezxrQ5I1i/1rdBxhlQYX1apUNGMKQg+PR0WSMZTJBq7oXiJy1chDx3Hsu9BzmRtZioI+08rfhf5
5/64vk4R2bTKeciGGrg/tQ9JZz1mljb2F+hpHQ==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
OGvrQZLXmvvbF71xNhKhIxNlYOSQn9IaiGgEQtrZEKAzaGZEFhQW3HaOKP9tDwC6SWAi08cVnwNa
i3ooGu2LSUjaHV5paqFPCJePlMiC7RvVsiZeoIeMNKSuMQbRXV/V64pjIfbgybi+4tFtsykOtMcz
7HcxjQieR12m6u+j69SJ0XPKTOSFly5NciTSLMqPFeG1ZB5hM+qvWA2sDgI763KIa0hn+Hgspe4w
C6n2vXendOQWYLCX7RyT3WXi263VAnnBVUg3a5HJMsb77JbS55C5umT9/R2Vd4rSBnqNWPUVAEW/
tTzBvBwoODLSNOJfgcjS0kdu1CFdZMAk+utKxA==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
l4QE1lFPilOEFiSAgsuCXS+1QqidtfdVsUFWa0TeaUaHconsb/W2wymwOECbHAJeCPSb25qGXF70
zYdKre3QhnhOQmgUJrq6zEQD0vtOR+uIbBTMqqcCrIvLGSr1Pstmy5VHryqwT3cLwFnpNMc6JdnW
YJpIe1cLLXpQzYgI63IbkaFeoG/voXZKlaHLYvsfy3bbFGamhP9d0XFTCmG2rIH+MONK2NDNHk3L
uXxb4kb0BpQTokSBaa7eijFtMzOylL83qm3lwgMLXWJfviEu5IrGZMteRcxS/goms9M6tcppxKpD
cz5SR6qZWSUBV+Sp/iGDo077Jlw1rGcKVYuYEvw75XlC4shhU0cVsePD+gLvSbGxXSYlw1wMrszy
K0aWBxW3UOsfrOJDpQWivxHJBevRk0UvBsAZeQr3PyacVLy0oRa4AoP+qGGewkHXmgh6Ru0m/h5m
YFSVaDzDy5EhT1GTmwu8p5DgLTp+3j4/fOJHlQs0A38no+ow/PeDupxw

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
V3SEz7geqXxZOwMuK075Pek1VaTH0+0T67xFXbEj0R1p1ArWr67rE37zw9mbL/KHzsU9rU6GtSH6
n3YX/RolBs6VVn90TKZmtOQHdR7KLO8rAIzCxujDJyCJ+UY3Dep73U65J0hM+mGdZFyfqJh43tB/
qM0aLpv4ZzuQryvw/K8lE7lxI/+61uVSPy1tbt0eSESsrmwfOLNIuJIXy2ZoEQVyIlMxpduRj/8c
COV8gH6ZzhNYxNIApuRVGB0IBfEyVHdXfmz2Bj9OUNNYMW4AcPAC042DpY2CNtXImwDGkfIXq9LR
9BwWSTQU4u5ksR9f/nerVsVjUdgHP2HtDtTTgg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
dnXLGDIeCoXbT19+XyfCeKm6XINsyLY/p3MrCO/tl1Pc2cx3WDcnIEJOTopO5Rr6hJntkYAWwNOm
lmxIJz6eVtOUUiTeB2UU4OHe2Wkd1pMwi/ErYEYdHWpnIzWdVeQ2S+5BiHxzRIoWwZfjs+OEex5i
6jKIxwd2VZ7Q9GwQqeIutRiyjaqAyC7Y/Y7OXOyzM/MLLC8RC+LBGuYsFYc97vc5B3WxfeYZOwtK
c2qH7aQ/AtoiLfZm/88sY1n8tf0xv9cMemQPbtBFnaic2aJojD8JkA9kQAe42CfBvuoSRdQ+gLQB
2Q3Epxfyo6H2Nz/+/gX4mbx9oyrK6NMtfaswZA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
G2DpvVGG89e7gXMmVEyowYyvyPbMRL0ssyUombEvQ+iWbPcj1BPON76QkNCL9q5bi5+WYhZuMs4B
OhwRYWHxJBKacot0UR5aJgItThc5O/8GPz/z4HCO8gfcf6lvESkAuFzoR6LH0XFhTxeUr0SzHR47
RRelfbAEj316cLKO9xYnEKCj7MuDQV33tHu/RVXx1TtNsxvDljULuTqtvmkXOwxYQRuNzvobDNU6
BdI4OXlzCHRBuJfIN1w1T3oYlBPUxrPdgNFlIWroe+3c0p6kO8He1tpQ0s5xbxw8p2t5sbF0EeQU
BkShFiZgxc4eP25lt8FMiHaAsawZvsr0cPF/Sw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 11840)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
