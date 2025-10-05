// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sun Sep  7 17:43:14 2025
// Host        : LAPTOP-LPVALG78 running 64-bit major release  (build 9200)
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
  (* C_XDEVICEFAMILY = "zynq" *) 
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
eyp+PQi41qwCdSPUTyb7b3B0IniAW9+DdOrQMF4CzCMPPwUxTjoaAe68VLCuRdsphtayuf/b1xQb
ZFZRO+fEjL7YCyLutL85j2+tm9iqWz9skYL2prVNEQTrIOqb3fm6DkGjDRG8rY+Jy9Bhymj5Fv6l
iYuzZHrIv9M6V9Cw9yeMMfa2YDXXbKlopM4fWOvlPKgOXg/5CN1MaCpMOgtz7f5tOFaoqksKhSlt
3qp441IZjN0j60oYPho8hdSCV4DQlpbJUItafUSLEd58zQ51p/Y69q5y3NBNA1iK9nwcc501KUf7
hc8ldKjQoDwFJR1y2PFZXfw4FXQ4W1dPLk3yTA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
xdc9USKpcI3jWwvbR7CI1nVcXZxSaIQwsTdhULMKmo2fC4npjTCzjBWKsVZr38Y9Sa96X1emUcby
6SjGqcvDTDP9TG0Y7RyilrDB+UgT5c9ek6CFFZ0YryGrlZqr/nQUwgNKTxYGrkFCvUr5stG2th4A
pS/MLcABTQLYIPlKRmtBLnQtpot9mWllRFgVkd5Vro7DRLwjmi4PMym0BuLRsX+HYephn6F0+Rr6
KWxpJ0YFQkaCWkgvExfE90uyMNoKPyxslcI/7+/k2a4xjavET9NrfWiJK6AR9fPBRW7eSw5lTfKm
XrOS3OfTBcagFZfi03NpIDjOS0zNsFd9yY9wHQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12128)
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
