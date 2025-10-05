// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Mar  3 10:01:29 2025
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
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [29:14]P;
  (* x_interface_info = "xilinx.com:signal:data:1.0 pcout_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME pcout_intf, LAYERED_METADATA undef" *) output [47:0]PCOUT;

  wire [15:0]A;
  wire [15:0]B;
  wire [30:0]C;
  wire [29:14]P;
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
  (* C_OUT_HIGH = "29" *) 
  (* C_OUT_LOW = "14" *) 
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
JXbLHt/6xZLAFCZSI+3wBeNT09HJcLssioQSyJFVO/79XLME9kKq8BpVlqZhyxNYj7yo1+gIAQj0
b33MQVQne7Bzl5TG1xbr9TReyNu4DxdsXp2etMTC//+wxhYyhHQhHS+VF35ubM+BhT7JIEAW23Hm
vqMIT2ArmKSUXbq8SiTp3/qvuPJe4B+mxNCS00Mt3LdQYPxs94Zts6mr0vT6HV06lMKchfJzIwUI
QGDSvkGboZPmtSJakqU7PqPgoYwkxG83FPROd8y2kZ3QVlwLxrDTL45RheHq56b8p6s1XxdJ/uB7
gTmCKoJlJYtgVjFNoOZ8eXTzl08/ImDfmaWajA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
EdXf5LqeqxyQ9RJ2phQPzaehl6qY+PkOVOAX0sWOw3gtzoRbnUsdr6RTRBLkYeMMmfSTTa2FAZdo
rWSpBwzOO/eTBgRul5SiwCplafUjXtZBzwd574wQxzDXZZ8vwbBWmJjqh0zotp74vB4WKWYXw0Bc
3ZRTvaxOPJ4ArC1gC3sEO+O+Lht3hrQvYXhNWBYx8UnKRzkxqQvvwem8GqyQC1brFoYcQfnMKm5V
S4DkdMmUDqw4Kstp2SW/8FBH/LFVTR7iB0TQNdio+qWj763cU+QyiSB+O6P7jfRj600YFJgOmERq
u3roCgYz8P/05CRnzhKoQazfKpTOlH/CzvIEIQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12144)
`pragma protect data_block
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
6Ota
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
