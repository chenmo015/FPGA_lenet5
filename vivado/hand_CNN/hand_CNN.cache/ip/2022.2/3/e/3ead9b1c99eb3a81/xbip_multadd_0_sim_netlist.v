// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Mar  3 17:03:26 2025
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
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [27:12]P;
  (* x_interface_info = "xilinx.com:signal:data:1.0 pcout_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME pcout_intf, LAYERED_METADATA undef" *) output [47:0]PCOUT;

  wire [15:0]A;
  wire [15:0]B;
  wire [30:0]C;
  wire [27:12]P;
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
  (* C_OUT_HIGH = "27" *) 
  (* C_OUT_LOW = "12" *) 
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
UdTowK5Zw5Dpvaz6mWE1pGPw/SJZbQM2jpYkkVWMEzRKgQNwoFjDUHu4nG17J7urH5S9oPJvI2dw
/p6WnjYui+/MDGvUEmRsXR5e3UqA0QfZwGN0W9jxAAdXoGKaJ16J4DDoXuppE4WPBlIcUZrEVgkr
3EyikwrxSaD1i08wm3CgDhgeTbZ3rafeZ5mIuwNBgqjk3VZ1wRAXBLHq4Thkzk23tmu3AVCH3RFc
aM8JCwrjkAItW9x7HONgL3a959YBNV6zDsjd8sBD12F/3da/IUdKwWPe/tRisA/OaiTfEoj/Us+N
/xsNZbSO02rtbjgmCyLAr19/gaIYCBZBVmExoA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
zyV0pMFVJ7G3dE2sdyqvdZlO8q2lR2x1+50mloivjdJ4KcskzFihANYfnzPRHaBSWCB79XdTY743
noSBLyGcI3o+UIr4fY/bmE67sjrELy5NamvCs9YHndMPvYB59sGljLfffZtL2gaFfIH7HHOFULsh
MGmG5Ek8kGdOEAAqP/70+FHnud7mzHBjR5ZaqalhH3Ll4rIrSDDz/0Hqo63Wdkp1xcbfO3o/fguV
PbWjpDZx3bfaOT9lLdghOUGv96zoWqbtLlBJ5XeeT62jjf3AqAIkLwIxzoMWncIZCV/azxmKQepQ
OACSXfKSJ8XwxqBXGayTymOsa2MLEn82SDb6fg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12144)
`pragma protect data_block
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
lVTB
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
