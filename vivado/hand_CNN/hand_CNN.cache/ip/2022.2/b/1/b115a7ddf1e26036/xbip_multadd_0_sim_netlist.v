// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Tue Mar  4 11:20:57 2025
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
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [26:11]P;
  (* x_interface_info = "xilinx.com:signal:data:1.0 pcout_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME pcout_intf, LAYERED_METADATA undef" *) output [47:0]PCOUT;

  wire [15:0]A;
  wire [15:0]B;
  wire [30:0]C;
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
  (* C_C_WIDTH = "31" *) 
  (* C_OUT_HIGH = "26" *) 
  (* C_OUT_LOW = "11" *) 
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
MiZKy0WPTmdaPZjDZaae9N+ddqYd4VBUaAFCDf/dqkzQjKefvqPPqcuKAfeNWOjl9ClVhIezm9Ww
271vV6ASa1+Vhd197PVKazFn4iJpLDNay76YMrddrzm5XGZQ6byjn9M6i1jfsxKgT+tcl2gUjumG
6U+eSI3GgehGpfvNCVVrN8wELdCWuVcHQs6S60mo40B0k4pogBp5fl0EAoDY1KwRl0McrGfyvyrq
ve5zwVc+S2zmcTr07ChGRj99Rq6BUOfRGNBj1oubyQZ2DpGaxdsKMI8/eUnXT9HLDYDJIJdof5gq
TkYng3/SFQoVzKOcPiPz0v9Ku4oar+/sIpuUow==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
eoaZWHsTj4G4ZwFtaITnlxxJhdAgcQXumt2qYPzIZFgvsO9yKxrEaXVCEFhUGOwiWpcqev4joOyE
HLGLtIOaVCKQhu5XZiqJxAel/WuMe2cYb4Nft2t3rtvETds7VHX09nwo58hrdxXjww7wJJvizs0b
iy4s/PLWlGe/4FZP+8j9SVcZLj+gSbd/ajtBo231UWkn4+mZBI9YJk61rw2E0Fjw1qNunHglu3c1
+Lv6uQSY8DpmH1/i+f5300PKNsvcC0DdOxX0DwhtaCTl9C+HWUak8T5xiWIjijzJ2H5ypyhESfK1
YM3jBWoIgOuL53WSdKlkn2ukCYKr3Elx5dJ2+Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12144)
`pragma protect data_block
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
PqiZ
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
