// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Tue Mar 11 15:40:09 2025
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12144)
`pragma protect data_block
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
gipH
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
