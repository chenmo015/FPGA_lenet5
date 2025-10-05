// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Mar  3 09:41:25 2025
// Host        : su54 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ xbip_multadd_0_sim_netlist.v
// Design      : xbip_multadd_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tlfgg484-2L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "xbip_multadd_0,xbip_multadd_v3_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "xbip_multadd_v3_0_17,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (A,
    B,
    C,
    SUBTRACT,
    P,
    PCOUT);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [15:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [15:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 c_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME c_intf, LAYERED_METADATA undef" *) input [30:0]C;
  (* x_interface_info = "xilinx.com:signal:data:1.0 subtract_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME subtract_intf, LAYERED_METADATA undef" *) input SUBTRACT;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [28:13]P;
  (* x_interface_info = "xilinx.com:signal:data:1.0 pcout_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME pcout_intf, LAYERED_METADATA undef" *) output [47:0]PCOUT;

  wire [15:0]A;
  wire [15:0]B;
  wire [30:0]C;
  wire [28:13]P;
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
  (* C_C_WIDTH = "31" *) 
  (* C_OUT_HIGH = "28" *) 
  (* C_OUT_LOW = "13" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_USE_PCIN = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "artix7l" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xbip_multadd_v3_0_17 U0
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
nYvoX2DeaSJvkKdxtplgZGhuUlAm2KpDvOeApMi/T6F7QguBx2aH19mp/6kyX1JJZ8PPF83PtA7Q
3GSCagdld38ZxIHRbwiYamYXhFvRfmK9bIOyfz8EBYRY1/DlcrpTFIRZPwcOrcqPSUkiqVUozi7A
MAh+QexP60yYlbc4tudBTvq6iErFePOhVmdqqOlhzf4hufSABxvW0AB9NLfGHjJcip9mUOw/ZsWI
aMjHTU4HwvLjmXsNTPZtWTDFsn3nysGYkfAJQ+nd/zJKHjJngAbUmcHAYVddonF/+D5rnGb10seo
FOEuHIkxWQp9TgzFVsRVrGjZLAIq9pJeplmWOw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
cusemKNI6oy3qn2nxR3nKH9ca2L0wUuEG1iBhZwCOfhd/r+l7acBUnqpBiDV6EXXaPg1V2ub0yi0
N7TpVjKMsKReQBuz4mTgdS89Mu4gLw2FwXHTj686hgS+Uh+Z3u1XMqAwDAvgXXRaH8Ir+Xkih2WV
un3tBgapJUTNFFg/uDrtq46oviHU5ff9DR95nFlZFhAFOu9zTAL771yre9jvKCMSxkyxlgUVy8A3
HgApEI+ZcdIj399mipMhYZGMf7/01cGZjCmNLHM4X1XCqMwv5rIwnB0LAjAyhz25gY0U5JYpWBvj
A8zV9aIt4PGAzaIHW9RhLlsgNj+gQbv2SxqKsw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12144)
`pragma protect data_block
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
+31L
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
