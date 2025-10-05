// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Fri Feb 28 10:52:45 2025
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
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [30:15]P;
  (* x_interface_info = "xilinx.com:signal:data:1.0 pcout_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME pcout_intf, LAYERED_METADATA undef" *) output [47:0]PCOUT;

  wire [15:0]A;
  wire [15:0]B;
  wire [30:0]C;
  wire [30:15]P;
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
  (* C_OUT_HIGH = "30" *) 
  (* C_OUT_LOW = "15" *) 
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
gJWB1Zgc2v1PMcgK2BeSrspX8yJrpbrIkR92VjdGd47PyHViVrZxfRxu/E86HVHY3yLs6mMDeSZC
UXpX5Co90+7NVxxpTb99mNNScelz1oZ18HAN56t3C/QkZ9AQ+UmHy+MJQUGCV9Y0ICKDwqnCGo2g
ATGQ1ui64CQ/6kVxd18LT19BB1iUNU61sTw3H/Oq0Z0iDYHHg6J5QN3YuI+i/OjFqmjDa/0rUN0c
sVj8ASDOUy8kGlZfhlJxJa4DZMjgNBwqPONTKukWfqd/SOAnjZlhkXe8doG0KJnTbseIUAGYmYjE
9Ctho0Y3OszNFG/d8I6Do490MDveWEmLBL++fw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Db6p7wB4gVr5p6jkB0lhT5hFA8H8EiNNlj/4qy2vxsriiDrtiTG5JJDXHyNiekPOyjx0M+BxPkAS
4pSI3STwC1yaFdS8gdFeLNy4YlqdjDPb+IAC+oPHMLwbaZeoXnhrYNXPw6qZtw9JX+rTRXn/DDmP
brh9mRVcfd08umjmeLhjac2nDo8Dex8OwUBiplfdLVD9b5NM7+Ze2+vox2zp1SH7a9U1zxApv7Sg
/kLO8sosf3IeIT8IvL6lqR31upiydIlQu1nw4NxSQQmh4jpKeRk4+a9HLISxvpmrG9ZDiEojShPN
ZZ8qBfUlHcsDAo0I/3mYTDleGhCPdAa5xDGlhA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12144)
`pragma protect data_block
62xs38GM30VzDXIpJAlPzeMlJH7gDbAYJS6MccV743KIbYC9X8Ty4rZkEE5pFc8maUnKhnAd47kH
gPKBZViFlzLwnFsmHIkF4+iI4farz5xJWFPWvoP7DxFKRHQD34SISO7q7n4QHd1iv9XtnBpsqHzA
oUaolhCpxr4exJCm20/H1vfM/cfgrntY3ssRUCVSL8MwaTMWXx2OQ4KjWQVF5ZLLt8xKf+7jUc7b
i5f6EkJOClHdh6RPToUQ6RT0TTiCJ7XFB4bGHB2b2Ok3l0QyLSn3HOpDReR3mCZbZcHmiAxHntZ2
wCGGgc++ax128ohVu31Gm3mCQe7P/QBifbMcMoJBkqDhvd09zcJ21NbWKbbxof/hFOUsTJ4k7ysM
DAl7520Oshs5JlYYYvgt3dJLmChvThGQ0Rq0LLi6VCbHrBx0OfZqSiizN8FfTtAeAZhZIHxQWZab
UXujnf0ulVTCfFNPBtjzoC3WR7RmOm96KNmrsQSV4j7C5F3vd3PleedC2LmdZkIavKi4xodqKhLB
zaCxA5pJA3gRcYfmcfQKJRrv7ovrWzverWAu5e3pF57hcP8moy/8ZHz9LXRIREGVNvQX7MAiULFF
5PEJ32F+OMxQURG/lCJFV9fStatrGwarf7uglQNJgdKmheKXWcVbcBDALGzLhvTbJxpccEGKRbPr
nzGhtRldddOOlLO3xkkNMu0UbFvPatLxKtDGXLxGHgxcgcPwStp6NuQ5ELEHjOjfgAGwx+TWzcvs
pfwvqPCtEg0Nz3zBPXtyI39/A9JN+oXS44p2LQfm9XsFp6IfHfT52ZaV1SMQf/ErgxEFESnZu7CE
F4OBPIrL3dN3SEyT1q0iysjw5rUdW7s9cf6OhKb3s71twzCORACO5VxGv87fDNY6BDCxgSLvDFeT
kzNWKY4TiN4YbNcY8CgpiwG3zxnlPkH3gmpbpCjZgM8X001fNTI/uC052fKc1yz79AgUd6ruOTKa
quLpDM0CTSEvaWQxy2goZnPYbrWxVWNvGH5BXyZM0MQawJAI+G5fULb7XqksbhpcritF4wb1HauW
tEW9PzQC9OAkqC02VCZDXVtOHGMbgIkSpCaYhOMb+Tsmgz//HJ1GIu3KXCmJrS6IvNxD6qqNultH
77m6zIrdKbP9Hevsa+dYrY/etVeY8qsIAWf8vT7QGL/9pucsyCdnFwe4Mb3cAvCLybAJl2n/wweq
5DV7bDDCGl7R0Rkd7MpXwA6k3LmaV/faySguUMMZE1gL1rClq9whiHHj92rxrj76ab1jqr1LyVZF
JIKSUBps5jkRIJS5Hb5IifpXcxblIs5Rj0dSKzX5qGRVx99zbUOIll+dpDEC7kO3eFhNGP7HzBAo
kKavjfAg0h9bPYeNlGabneEVc8/7n4pDmZ3vQpDmaM37ZjDRHv/PIgkdjxOZVj5e7q524VFwsv2W
y+pH4txa9sr/gYJ+x/+y13nT9xqE0r0YEBunOSEmjlNt6YFhJhArT3m2okJ1oz+89VQNSPh+PGun
lv0kfwsUPyuanpjZs5Upo79/EgVTykxl1uTmhDFcjujoAzMw9Hb5T+jc49FdXMwPVDFwF17OO2hg
mycC3l5b/Hsfhzj1C09VxYqDLQ2HK5tYN1ukek0uIxZpIOSsgBI+z4ETsefty9/MzX0ec0rU5q7t
NE7CaoV0apThbF0D/m/yPwSs2kJMLv5VCs/XpnT2tE0nalgDlCDH2mlU9pk+WyU/IVIjPqDJroU3
/t6SLgW0o1JXT7xaJcv76bG2zdN29yU7anw0A9iheLG2m1gXRQqmmiUEWkB97MX9ep24eCDjv8tb
/YDMJsimJ76CZLuNM+WbKseRiVf9uMPIBaJXpVBYFKZVoME06iuoLxTbIc5+Deuvsg8woaUjWVj7
m2z0c8+y9E/LtjxBTcVat50K+kLZbqYWHb9gT5DV1E7uyU/yHIjk2V8lMousiRv05kSPEUGVbAv5
WIbnbbx0JtScv07bLV2nXGLzUE7ANj1OtHDtPnFEMJENbUuFCxD7RSBcFzqxInWifF/me5Pbd3d9
yBbR+AgMJL550Lsd4poYFyLcK2m1I9IQmiS0P06x7efwWr692/GKufhHm8dj0inkb/3DWCYiBU0f
RTN87se5PHDS+oaD5Pj2aSTei3RpDwq1qOx4X038f0hsavV8K01wY8fW4MtI0bITwj8NTzqSbyDL
yXULmwLGqT2I4W/eTdigfmslZNvRQeaUDwb27SpvrIe9EeIYTr54ane15ngc24MNT8a7HvZ+B1qO
cUX8gGOM7xMeC//udbDwECcyL4zAFcfAKwo7m/El/3CgXOEc5keUKi2Fgp1Ur38jxJl8f1MWpfMf
mZDcmp1ySt0zGw9nkbXi2mQVdtvFzhcLjnJLp2sef4eXi5bfpDnPrW1b+RhDLZLd+Xo2MYegguDd
qIcAmZpE1iIXsiKG4KYBjRzVKrnJPlm7RJq6kxlKeXmqBBHyoHe6EDM4hBqpE6ODJB01/1X4aHbT
1ttE4c2PMDr8fQ1aAgcXEjc3r7gypwJQxhdDULy5XKZWIFYq4aJx39+JcQfNEb8CIAfXu/fA9fHV
/mRGzvxolbr68zIl4Nj/sGLTfqPxZJice4jvwmSlt0mdXsTNE0cWmlY0aQ3d0UfHFVkECWTmRVzY
HHZh1iaLJ/Zk0TJSPuQYngYX+JSAn8vVomZhV57BPmZ0lU3wVSUgSDwcZ3rB9VgIdxX5Ob6c+RWT
W50RRqOSabbFKnOd8u1Zms+oTXk/mrkJB9JJfu79NxkAJos9yULuaSZmRagsyxEBDZt4y13tvm4V
elsyU3GFQ7/DjkkjcJUdZnVWlXU6zSELxfKKyf875aCGLMwnlsT4jL1qg9kYKhJakFpQUEjzK5sL
ay+ZUfsfP5aIkITDc7xEhhzhDXlH2KIO3OQ27Kj1CdmneBHWFGf/BveaCbviIUs9A5A02igPTY1R
RUKJ8aQB5UoM9+H4OFCYDcnnGOgCzi28oYBrAhnV7fHRGBg4VdDggT4GhQM3U9Ty1a+kjp1xiA9a
HCd0z22wErKl4iOhC2g/R4Cfx9AjJHL1D5YSGnOWx6dCZaDqOKvdOLot4+uHCiy0oYliaaed0bUG
7x8N7bLTuHfvxXs9fN1rld0WsbkXOEByqpPBJ334NYZDLaV95HTWh0pFLBCMw9LjYLo7fvH9R0ys
RrRV1nZ39rMYrA0lfF0bH9/YWnyZaWQAs6+DzoAFEy3NA4BTUUEMkxrCBIs3+fg+D3rUcw19pGDv
M0rvVkxY6lUE8fVMEzGmI/a7rTTH5bvqPIuR4vcGlpD4vo1aVSbOdLYv6enaF3nABCCA+mYQZdgr
An5RoSGL4aBlsdmae0XrC+xpogJUcK28qtVZLDrNsQBtqffYWBp4nj/sCSXuFhzW8CFdh/bMpFSN
n8L22FcqmUZc5x8mRzTR9S+ivL6KY5ze3bgpFdoqtDmPiWMmsqXZAaRWmgyQ3tgwCfh/qEnCY3sw
xPKi5ihiDX+jaQT1EXOldmAOR0zMqQi+JpZAQu3XNCsoNS7cYx1iuUHVu5SNFnqgPLZDychQQWXk
nH+vfKqU2Bvpw+/sjQx0MrLB+MWlz7qXhNjf5iAxP1iyNfP4oQIMOtvgQDQIMtLusqdT9CgpCVV8
Z4QaWQNzHbU4gxmu0F2Ge3ub6Jv94NCIS/MST8fQTjk2UkrID74lXsb5xSnwGiwtpB7I1sfDwY9d
v1HnSTC7eabRhsBE3Yb/oBAh64qZmR9ahlLQ4xd5sL2liLGAZ7nr7cXoitO9tgNZyNG2/mZzC/a6
9hQgRyRlS9h6yMlPQ7PsSXTn3oGGGNAwRtkTT0W7/cQQlpeYSaydd5N6Fql2WoD5EpuayR4gzsjf
h9KkZyGz4cY3F23whPSJIJCyMNHALcLqgcZ1Fsar5MkPGsVS7TBTPc2oIpZeCA9dcmE52VlXelon
l5moXpW39SEfectzGN+QoYNIPY4XPr1hny6sF+mbj87aZpCOCBA+/96uQHGIgMfEza8zNwxgqAhj
IfZbQKrHlXJ3UkknFXkAep7pJHyBp+chKXb6EXz+d46eaXPQDYiMbSH4de7vuJTAYCEkrGDPp3NH
/XVCkEMxzEONMbaBbJInyAHGCoIU7tdhyMHGjeYanMcZre2KJhVrh21waAS0r5WJWAc9AOCaZNe4
fsrZk/9JK6e2ITSvF90/3wcgpDvnzekfP3y3fGCTc4whBNYEcbKyBh7hci16341cy3M4XJ/mOp07
xlt9Vy5ClGepBm4UBMKFcq1N06ECirmjBivx+DSH089vpVFuzLn9+Bg9HYGgE4PFlux8GoeKFNr5
9rUvh9rFjf+nHJMwQpJhdfYAUzy90QcooS8lxT6hBBfSFZaWZLBvITEE1i2S2uoZJyH9pTahDpiS
3NKTnTonZ7PDOz/rrtnskpGOm47D3rdsSl4OW0RjZ6VOIguL8UFB76nfIT4+TvT8kuPTTa3QuDEC
z7R1yt1mKyLmAg4WpIGya2MAhY3m31tGZwWwxNVPm+3B/W/EXOpvBZ7wSDaJKvyuFgym5vWE0SvD
N9WUn4E8r4OS7XqW7o06rOZjX1bvohk9FVLl36xZIprpyl35jH6mtLG7lCB/rjj6p38a+rH44F1/
DKrlpHrxXUevhUo6Mi/7tD1XNPYZJh4fuosADyDzrBM5c5K4lmY7h5CzX25l0xlLWeKuVjMpERnN
kqQVWXP8DHqKOoc/0DDP7h12zZIPLFf+aUpnkp7ySk6+FUoIzVaKI77NocJiqbQHG9OXmWoxfgPx
JZmUDISK7Ll+h+HBjcycPMF4lVAZ/eoInB0b1mRj3DcELbWjWnRjW77YsIbF4s2Xbo5UDazAobM7
0J3R/7+Ludm91gweLRDEJz03a9V6QVZBb9tBrKpCFav4T6LLMNtaRIurvuT2uWV+v+4r1q6Uj3Qk
7bqALRKyVSxjDHkfDKEfDjnwX2wLcai4d5PVZDpVP4mR28k7cLIBEfoyiF8rpgA91uAPy2kVf4w7
yNmV+riFITGn/sMzm1/HwV/cUtwDJe2TN7a2F9sDHN4Tad+bHKS9rHtFnnDBxi1s0Cd17CIW+e1f
NTzTI94MJcGoHCnp2112uPn48AGdmD/cNjPbITK5qARevD4ZS7LNs5edPkSf8rr34vyLH4z7Rrwk
Xmgm7pcNqp6d1RLiN99UlGFWXiwoH8tmrPV5fXbTDgPFeEK7qWYTGskaxmmjGtl/0iBqWFSCvHmS
Bew+kjzeRsyc8IQbX14Qok5gL88QVclBlW8GVYsjUMePP3NdtfNxcqCJbqnI3O5Nx4eDHUJdTvcn
r62x2EPrE0ZCQLeip/VA7XRnPxt2KxQISv3R2jQN11zjGHsZHuuR5hMKbrBcOCMZ/JK4E+KwBD0z
EmRQyImaA8NpWBpSuScupspTomhbvBRSYCy88rHAHw9EUy27KTkT/qIKVudLTkRmoKNTNCayA7Ag
7vkXQL47xfUhU2fw66rhgKPIo66bgfuGse5tQVoKMrJHqPlq6AbGn32QVl2V7rbGVS/ssPx1zTYN
IqYxt9Pof5N/VUjnaftAuunYCRKpKeZ9Y4tBRqrlaNKYJ4aYzzk0scx30g/NWUIQprqM7VHa2aQW
J2bIZ9tAXzKnLU3A22LEzXu7XgxI4ka2astCgHjZ7mgoIcfDzwrq4e1i0wths5KuVVrwBZ9pZFql
Y9kzRYKOnFtiItwHhVBTfYjN5G7u814gH/ZV/scJeRtVqQTzix92Kocq4SNq1KIVo/rt3nL+gVOF
iru4bQAa5Jjy/wfJOpV6T90tY4D7uuX3LBB3Ve+BARcotwO+nD3SqkJO1/wD8uJ4yu1swGsyC3ZK
/6k3mHYA4vZj4/DAOH1Eq63SaNLiL3GzhWZsFEp7rl7OaKPuzeFBdtXfiB93izcMWAbknpRlnsn4
RogJWNu7OfgEu1naTzNiT0XF3/Hj/vZ1hoDCepJBLAwxJ5kLcFgt3iAbg9gdWifrRu4Wp2qro5L3
ZfB9kDRxlKXymD8oRNpOrUmF0ziAOz3Wc7zhys7gExQg7fTdEU9s3i1VSzxmBIfwVE7hrh35FlPb
OSiZPRyI4UG8y1f9XZwjOEyxallbsiOTEAm2kkgLxpxIsp94azWV+cuie6lTRGw1U5gwGhEQwqbh
o63a8rBI14+EKxI7hKXnSZgepA6neGqGTr1NaY1c/QVyllkaqAyfEHtKPcH3lR6fk2FCOwO5bgi9
L1FzZfO1MNJLV9DbqPzHChyVRRTrE4bMREUeK7VoX73/Dprz0B2OuQW5asaTs67/9mU8cpe4nyTR
pIlEMPREby3OXugk6I1pmG3ZvLmmrOynx2/F+vfoxbOvmLnPnZH263MAQuvTjV+LOdv3kpQlXuNs
H3c2S1fHWRgu0uZdikRjDlHbY5kFF1RAh7drn/hDQPX1pIm+F2J1fDibIVnVCNF3wNMxfBn2N08m
iZaRfSYleqKWCqOOZhUtHddmCFhkieHwpyftj2Mm1wwHm4ap10ZVEgtaqH/lP6qLqMBWe0LIwtEk
O2J8PGGQk9vCC9/uEPNhXN1pCI1xwS9CRmCagXE2Etrf6I6pMTAo0RO6dsK9VYdyA/NZUr57kZXe
ecbc0uS+JdFE0qaKdgMqcwe71tDD50qwmm3JIeMCoFPIRlMs8aDZaHkrb6e5lT9xC4fK8/rvOv6l
UQdefC3H/3LYNPK7NxP1K92euzg9T92ySoGqpprghxf5SNO0vZ6hFMic2oa2XlPDiLSvAiuWpn6c
rB0hY6YRd0mpjYQZk4XokcORLf8LGk+YzsCVlCzv+mkUxgBFp0rEUAUBZcBBKe/5py9vSzSNsht3
CWHNf/Fmb34ujUqpfubo3jwCEaek7hH7CIjhyPy+vWwSEYNSUXAdgeCv5PpAmjTX2BzEEeUekcDK
11qRWeT+35Ci6sQTv+Q9kFvrNTiFnKInNkfuzEvxEAMod5WJQyViHznh9qUrjpArsXagyaXOxl3L
wOcddorEjXvGP4brldIqFJyEFQKDrPQL8n87rdId9GHSHK9MgM7ofRYDUH1xQlbj6Y3Lw0NWbRh8
4BYO4z8LE9yGqbZ55gYDhw4+JdSaAvXsSELa68c22gugB0XTbw08LlJG2rbds68Cq2u0jSUO7LTh
f98Fs9PzpM92dtayw6omg9a8gO0he/4sBgiXEEjQZOP18HihS677F+0vW1963vrvS+x9RFpcuOLH
UM34U5AdTBnFcjd+Tywuwd47r25v7T6REBMt7KoM2XveOQlSnvzdl4gNjmryLBRMdV1VAK3gKWEx
5a6leGTpGbj06cySharEOk/xvrJ4CwwKHriHegFcjO1xYg+puqvVUT4IsX6J7DdGkACk3MC36qSv
gHqUYcJdwJk+QrMX7Abm/kXskX5ujAIMmZFOW563IxPbHgH1M2J28Yd0LplKd8hVCScGfMuQaJ/5
T7T1N3ii11Zimc2Pu2XWrcrtzJiF14wEhiV+rz6StZ99A+F7B6yV6wJqHIL6hN7e2b7zgNx2EMrS
AdVajsOFE19slJ7iYCOoxT8dEugtoWEdGktTRq4Vr7KiZBEoBoYJZGJmdDhweHa1HRqRPKOchd9G
Uy9071jbJGazZ7m4Atvtel5QqgY03kII2gT7SNSb7/hFqZFwqZTwqviRjuA5ln24HtQEsaUZTus2
2zXEVzd/mlS2ZwrVdnHk6NY9BxTs+zJrD7WxvdSt1kG2j1hgNDe9Tfy+LVr1l4oWTnKzbAW/TfjW
lQQc8VfnB1v50jj1EIqneylbeMuTQu873FX62whn+QCI1q0ZGNPHkeqsw1f8AvKA+nBnVzBy9U7b
AcV2td2DeY9gJeVETiRoZGboDLgzcRTLqa2BwXauQlThiPs90lJPDbSkAZYKfYUmcqQFueMKw/ex
aNXApyB1TdE5plNqlCcs1I8d3sDgM5kPKO79FIPqUhviwNTpcvU1MIpYleKghD0j+cirENsB26i6
FT8I60afGG3fx0y+KusncxQ08cdKT8GDnZv3N/bobtlCGYA+Jz3u/T6IUdMqQ+o0MdnhjwMKptE6
de6fIxTIFGoSakkB2LGPIT5JyZpp1ZYzi7aLng/K47a30PfDNb0ilb+ONbEWVBmpgbbGCF8UVqMH
9rUWlcV83BdyZSploJ2xuiIWeBisZ6r+meEmrtK0wc2PztsDEPHtfazPqxxAMEDG1rhvHspBaYYV
xQUFEmicB8KmEDixDNmSueZmBNB/0+MaCokbpgtPkvLe47z50vf/drpHjwjNyOO72Uxoqg96MMDZ
OwRiSZG+t2XLt6xdF6cEdIfzwpqpxY9ZeO4hQAq47D+onYRFl3chkXg9LG9EwxYS0RAc4TPLZPPO
P0vUBwal39QeNqP+ylYuTXV3wkxwtmIim8CvVgZsQOFkmO3u1qhCBZmtt1A6bq551YONvxZU9o2+
EGSZdhr47FqPAgsHFq7EOZDkdNs/5WCg7Dq/u4SMS67ng4zf71Tsaj6upYTQeje6POt05xMLrdDT
dnkv53arJwUPkl80AplKfBSCwlB9uzH0FEP/yryb4q12a87mWcYTqv2ALs5RB5hR6NM0VLD9zXtW
R/6xrJ0EidFqAVXbswT4l8rb4hy7EHZruvtfV8iLtnywpDTMJffacWFzKgnOukflG4/X1WTEfbQh
IKJlbN4Sf6vSIEApmDbkIt1XzkGh30mhbqsysFsN3syM75tiS5bDpov6Z2VYYJrmhbqKF/24d3vd
Re8E4p+QUX6I78W9DLZqMQ7kumE9XoXT3zIOqft7lHfXLsk0JUGwzqBnzJt76HudFVnaOmM1hJK6
kOqFZaDKRvh03G5qIGukrZeugN/zRbvwIDy8OVPgYL7p8PsVv6P85VJm1NLA1qZ90f8Gc4+R3E3u
5xmHf8IsmSZszQfjoZAp72TBsl6GnCMLG1Xmfoachyv2zQR48gDCTes8BZDeuAD/UY0hJRQv5/iU
2kDW8q/NCV2ZQVdJiyPNDD5XSOEFRgHtTP6k6V9DsxzdzypU5YBO9wC9rRNdPQvVUFXv18g0J6jM
r+t7i9WbH86ZR0sHwU+vEM33B3P1RzgUviVOIivpRgJkCdmkegKXJhl44L3RQt67R2nAEEr5CBd4
DcFXJrlUDAhwoGCUwoiYtP6kKEgciOlsAw1hZw5l04qJw0hNLp983UzbZNt5eoA7Kg6ng4vbTuAk
F6Qln17ZtazvVFQbE2mfh0tczRwcyAjD/3riBIHKDBbwTEfjDrWilugIq4lyN+JrZ685Imp62iQm
+mAdhc2YgjPWE2PrPh2BMaS+S7kOByV0kWYqdHf1BeKbzCcboGZ5eCe9aLZ/gSwJKSBZZnLafPgZ
x+EuouWa9x7U1kWJI4bmgryTXCw0I6lnxJM8n8SRoqEKJvy/B00lqaB0DsTcfGDe+/5zBKJ9Ufgc
lcuELJkNX7hV19SEfwVZaor0WiytDnRruzw+PVS1EVKzVaMuscWGmjUqfoFp9CPtJDp6TIYsu9xM
eHbnZNiTfhPLTpKR0DOw2H+iz139kZ9tscWRjLH+zYeWh/jWsQO17MGsprqTFlnh45gATyPolySf
qLzKHZ1K4Gl1sRh484rleu0gcVShnKriUoimJhxTQuk8VuPfR5Svy67MmtaZrxgm5+bja/Go68jm
ln2KGLkak6P4MseyE7PKg29tbsgszhWRRFIbj25whQdyM2/cSUYAKTygtoF/Zldi84BPmtnAuU8g
xb968AvfALDCsnJewny84MloNmtJSocVBFAo0yqbxOmkJr2lwOLLuud7IQmqprb7NOJpkQgRJo/U
O4jQ5SgqgE4sxCVfjqRUrnsT1zgE/bkJSjjoSNPCaJ9WvFl7b4bp7gnORO+QIADSlzwwA8pNfcWy
7l7PCtvo7ES2uNVykYPbit01UPIowH7IUmg76p33oRwyyrwQLeWO5QiPnQAFizhHFN30EalH5hS2
kyYlYjgsd7huXbEY/dK5zsRJHccY/T10gzlE42cP4YdDTkvRVBqobnbDwmrE8KvwkgqgygXY32zo
vOTgyp4tp33+g+Cuwz7WPNImuUu3ZKkS7j8Db3VNPamoQ//fPLZEWHXr6omk+6Lmy+euQBQKZ+9t
cqyMatAqAYpaopiLb73osdZE/VA7iu7rA+odN5xI/FFHJIAJF7ojLZdokbmIXOAFOmSIfDNNN9BA
oZC3RZizowl5xebbCLY+JUHU17I7vYMgFfCjHlmgjf82oDyLpE1ieM/XUYC3nIoOW0zAUgp5+RjU
32bEA0UeLcWe8rOSbAop2c2iVnyuHqwpBMrF4UyLv5XPVd7FtjnNkhjzuI3g5HPf2z1LnIFhi5i6
ISaUpc+6O8bc1lQeFXk00Xity3Yrk5OHHHdX9Psoi/wZJfS9JCxVl6RXv6rEKkvp0GQgeIwOKLJS
87L0rDOGzd4ilt4rr0RSXhRFgl+6eQgWbfiUooKrn0U17hargIFAfLFWSSKzlCAW9Ny7ZaU3x5Bo
H79Z4Iog+O2T1+VpLoPR8FCUzVjJtkASv/sIOBEN+Df+Tl88HliCZWUlKSMHdNfc2emwDULAZiHj
shgcOGk9rAeXLd+ZKspDrxGyXNf4gX0juU2TsEpXNeBrUAcqYxtMU8XETDareKO1oZ3Z3JI7L3vi
t4+mUhU8EDbZaS+tOoAeaE46bFCKl00CAqMX6xRGDz/UyWf3GRx0KkM0lbMohrR7OwTIfmk+NTu/
i/Guqin7ZFUWEWrIIv6fU8ML5VYgH9/sAOJRldrvNf92p8gN9Sg6gLQe+Xiu4QuKKqrIU4eVbznh
zsKE/GIuLpcW24VMWeDws0FUdWUtSUlyPgDOfYbaq5cEqenmzwDUzWCmTAycb6e2oeu16oBI3TER
3TD6VwIne0MNHYPY/mkyMU2lHfoRzsSU2fuvuI0G68MaiBoy+gLynFNirp7Eq91G4M9fnz5FBoDR
I23obiooyL3CoFX34ZIjORqA/+Bd0CsTK4C3nEAzNhYOyo7dYAo3J1PebV65r8QHiUmgHuvqRyDe
slfeX5OsegIwmaln2H2T99TOgyGDJ1/fZJ95t5qgiKfm5r0HZMsFXFTt1ciDt5t/5TXlDHBj7tum
v2YvDaOcuYTORk+fnpjkwRqc+MybLyhZxgTKyWkapsT4B+0bo+37I1WkX2AAeRPTp9b8cXfQCEW6
JFudOD5DuV3fi2lGx1C4Q71hCHsItxH0dS5F9ZgHLms16mqVC6gPiKqA4RDorFIQwbhfIngMhDXC
D4fLlKBnJLrRpVSKGBtZKlFT3EQvRBniMh66McBab0Djk78m8y1uzV6zQpAsmqO7w84px5t+hFmS
ZSuVxD5ZCjnNh2wXrFPJ/bPOT4akLdP8gZkuf9GUANbYu9Y4uye3au+R26t+zQOkEebnldymVdeh
rLBQyCbZsXPhbX0t5VzqEwWRUxnV3s11AdJw4PsuU6/ghAAnlBQRwnpUzhEZMa8G1+uMoLzO59zp
KHdYPkWY0+EvFl1fTFEIbx46WfzcoGgSsYj8GAbrGWpize089Tfk14WiAkov+55hWr9CVNW8M59x
Mmz7d+gakMU+SUls6ILU9Kijq7BE+V5s2KTLhnADHknFM4XTbmBIF2q+V5YxbvDrONKXTp855Sfg
npO7gdvv4eJpkPZLJhux0MaErb+glQR6knser+h3IwChI7D+71GyJ7RgOKHptiI/oGQK6XYYwB4r
GWKYS93gldaH/pzJwX2wZA4zaGJ0EEbz4NVQYvOUXSNoWklZaoZ7zbi+JiehlrNJfe7F5BDdO1Bl
89bhdmMfVFHlZliqb+k4sy4tCcAcauXMJzDrK3L2J6XKJ+f2KIcxid9mMakhn2Z9iCux917lLKQB
pIhWjvkx/0QZqKKC1D+657F9DPfDCj3ISM0beUXHUaVkgRxRIuf9by6LWxG+P1u7hY0WYA2tp2TZ
3E4+3DSCyEF2acF63yKl6stUf3X9aHo6oZMEnSa+7bEyremdjfNE0sUmH06mWb1Wg183t0FYjehP
CJhiR4bv9k4u5ufO/XiPpbwMY33d7rfcsK7RoA4OZyzK2Op6XajoWjHpVX5SQpv4ofmFJ7k03GCv
0y38eC4P2yDRFHAXrmGsMw5k6E7Sohci6bY453+uTzGjb5uYDiu2f4oWS5FrM2TidDUsyFksyjMg
y1F6QvFH/O4hYVYFMBN3MwIxbb+TOkMf7WXurMJU9VDzc5OpbZxYNm8igeCrLh1OdfuHRfiv/KIo
2YyuKniQyQr3LuWfhgnzb0gW7yENIBL6vRZiFs/LRBbTdl/ATwV5tHI5YM2qm8T+n01MniYcCaj/
4pbDrYIjse3+i00+XX/84uhe5vAkSaLhiXXdC0rG6VnG4do/YXA/btERjY9tSoUFWi5yV2zriTND
Z2NslxHgnge3oaRXdlHmdIQzop65pcwzs878cPABJCnMD6GaOJwJUYZGaC9WBBfkeNkPw/BLnUNp
ij7nJ4BUgbYWB/35LdxDpH8qCMmUDjjEU20tuP0lDvAMvqJtX/CMhen0PnojArbqB2yysO1a7Au+
JPVakz9d0jdRYmgJH3Ne/31e69pxUHPCUxL6vogLV6/VGJRSfWoxdCa3FfWFXIw8/1oDKWwuSjzR
Bk36Fz8YgROd/84ETEtKxwq/BjyTMOon81i0G7tQjxoQjbNISX7fnEPo8Dv7HBop75b0A+nVnhFy
TqL5G1LLGVafCa+cqnVXgZW4f1w2lS8ctJ0lz38Ba+1YuXinPTVNGdn5+pTLJ3iFrS5gcUE8eETY
nl1i24xeDo769ljMr6ja2zTMgcb7ZPkwtIIaDXFGXYCpHudjgM+vqIOl6Jr6+6CYctfZfnxUURZs
wBiV9uwqFCXsuJjH0VkZQprDWEc3DV32QdDNAdzzIPukfyOR7MF0i49SakxPA5LnTMrQQqu6tnAi
19NsdNk56hfLlS06ATwiS9AiOdfFg6uq1QAojnY8rD3Zm9vWFMnRmMnSZApJEhE7VwFjrCvrVlCM
5IRx+eHoLeo56g8WWpd6vBOOBgIeEB9j2KLUaSpeOroSvh6GM55cY3ENiKyBFS2c+5giKqDQLrQs
K7TTqRemjmMxKa+PPeaB7KJmZcomdhlj0ed24DhZaqGlJVgGE3LffkqwqIaOejI1ITCHnCGr4ph6
AO9rrQgGmbwGtSoy+NMbnnwdsyp52W5QsqrdvyJ1FRwNrxPixVGGZYgR+UM7KOO+ISgxLlxYgC6a
i5ypdwSW7KdeN04aQHa4d4J/bVgY6wLn97bXKNaoRNYqhtE5yxLg+TOU0o5K5+8eIzFC19bICa/S
QfgPo4m0JvRtatjb4P+ayFpfAc1CxABcxlOGgAYVwOX+HxpFrQCKfDvWNyOuWY3IVu2vRC1Vus8j
+NVrXQdBqiQgkCgj5+GLN6kT4RZnXFc53+3khaQNevFMprUK9QwjIKqCnQAa40upnUH/08m1fsRZ
Kaylv/jPQcTEUC8F8yxXwh9jPKueTkx/LtIQFXPaRUhLyns0qiGWmuDPiIIgHwZKWlHBbd+sM5nv
DiKQ159Hy8U8IMCIbRAtWcGPjNbCmIKChExdT7on8orTRYEdzRUbcDYqebPDwlduE8KtZUge4/q0
wgp2o7H0hFdH2KxocVS3CyIGk1jKkiFNZ4xJFVxn9i69R+hECRkgesROReM2CChfbIAqRGs3UpdB
DVde/6kjsrqONXtAXPYqtj2Xa+nI92uokwDM7Zu7wz8Saktsi5QoEktmT9OqgduAFWxz3i2K6tYs
vbZu6laGNn6Q3ewUQrKMsJbgYpKuytSJIbwJXl2z85pryDB6t9oDEGpFgfXQadv5CR6oe9hgf+iT
GgPLT020fL2jNNK7UlZeJf073HAGobX2o22Qf4YpoL6osszHa0F3Kv1yBGAriXUC/pExvUiCTtM9
jiZ5B/kKz/zr3CJMJRXNe24fB2ERiO66uWK62+7KkoDpV0GGPHE0/RqhaujV5B11BN50QPDAwDIA
sVYp1pf9Ll+bSk+CM5wsw84AZY7zfm3PhcDOCwG2MPBNa/G/YTgS0I2ZdaEdBNUzDFCTkxfl2ACX
6OP4IgotxetOXb+BhAPhIdSE6ZC54fBvE9mOw3ZqDWaSazVI7/XlOegi7QsGcNvjY+Zt6qYrSXs4
egL/zXCwCU5dDkF9l5KmoGDjgjdAS+Rgs4Snz34LbS43bJkVdUbT2+03QudGISL/y+nvOA/l1tm8
rFxxf5OS3RGRLAXQmR12D6+zsiqmaGJocLOQwoh0Lf6Fm7jiuxIl/3C3FxeL7HMgO0nT62RNKqw+
2ypL1S0bmRk4rRJoqOJQeqOflaaTl47Q5QQ3Ul7LHRd/2Si7+ld13b6a+DkCBqPy9EsF4TOmv8hR
W3f3KbIvOUBrfforHRQ/eweEqrxWPiDsjHcT50VAlCEjNu3nQ6lOvEt4VTwmBThIUP2Z60VcFy3p
KVk8Y3ti8pjvrEP40OH+Iw5RDfF8qXxDdh3thrGiVjMLad3xSVAGvNQ57xvWLjebH2Gwe39gcOnX
5abTO+KM1ANodw8/DF0edJOkDQ5ZmVZM7wRYn3OGSFEZcY3UZBbwnNjidxImbNN30Ed5S6a1pdCE
RUhct5ZVOT3zKQqaUEll2FCcBiMs53oc6ufllKwb2y1RwXW+GMc+YUvG0tXaWhOuipiX/UClkQrN
QdcRFYDz7ranjAvkeSkE/AMG0nhCMCEac2cKIrWEBq1mdljfQSvHmLFnxnW7jWuNnbMqnrGJIut0
0mbR4cuAhYFfBNQTF/AD/vh1bp9X5YJ1Yn7gZNC0E4Nj3iU+Q8zutliNaDqnmC3p2svm8OEyJjoE
33Pk0ohvwOWk1zF4gOGOsD+sgqN+NYhLXl9z1444HpBxAZ/ar1Mvpkz3z7qroJGVR/VGux4vWFI/
85GUp1oxy0q+BreLIXSOC65y8WnKdWiGb9/K7C9f0JFWlgdl6KXXZw+Dqv2OMaA2ZFe+eK/GVyed
j9uxHmHRw9kZLeSuKAJGFKsEBYH+Aq90wjfcSmeX/RUv0j7kftqhWZm4fWd52hsfrBC0EIS+O5QW
w8wmT6rgQqLa227T341sUeoIYp3HPeb4Fzmb1PsGKf3W/HztRGPI/9LUegqC/L5R/3epUqzJd1cv
mEIxC8XwTJUTKkF48fgKFzgNz1qVWZQrNtV54xFJGazHhoB9Xtwpa/2VdtPXE0DXW+ZN2qp8er/W
10ykMDFfsmetSFCELwfcEmiVHAdvEa87LwlqiLCHmOXOevts5XHZ5+tTgLNXE0q2+4w9L7Ztccp0
/JjszHRwuiqU2Do31TRg3hDTSZjhngr10jmfjstzgNHGgZirbw+lv6FaNI4iG8xDK6N14qExg5ai
B1VcYwtZBg+EUjS5Dh4PgPuixCcR16qprgOPOGAQo2UuuHNeDe7rqwpXXe+0/6Td+91WGFNn/iGl
OZvN/U3kYIx3TohZv8ITldqZ+WmzfmXIDyNb5qWO4lAFjH10XGv/PMohuycQz5vCbiexYqgAmqAn
Bis/g3qcpeaKE1N6MsRraK6cXSe2Dlxt+5dknQne4FxQ20X5Y3E/wenT+Lm4P0ZZ4Nm/RLbIwCjS
ZjIxS/dZAVQRJtnX4cVe+Wvtnke1caWWXiDPqNVP/cZfzXTHFKCVRdFeWYgbGP3HYweYdI7l8ekt
DEAEBZWPfqdzr435n5y7Kyd8q0A/SjKzLfM4eDg9X85JIfTWYl8gv3/vpfLdkJipRezl8P6ICTtL
MbAchw81Xa325xkyiv6NXT+sMIm5vRSwBk64vZ6eYJ3N7qmOojrHafJX57ZMSOz3ped/njTLIwv9
POr6Ued+eeuC+aQtX6+Mwbyjh23ra/0bUp3CqaJV5T+vSBTx7jrTZBR4nv76EKSZIPf/Ku4/U90x
Ibnear0QlYfU0FLJbadPxpC1B6uewtSQpZKk3PPk49OYmAgbkMa5FV0ilDq1htYzwDiFClVzZ8HV
0pBwMe4WicjwX5TFdqWKIms/h8jOh4wF/VtsJLhFDO8cYmPEwh1ywL3kICZHz18/WJ9QsHncDWlT
a7cjwah8fWLTo8r3it5vpRMuRO9HFrcUiPCwOLIJhSqrsrYzXtCxLeC7CJjqixYcTtbaoL1To8Ej
fCMZPPMZIZN/OmOeeG708qIndGmA3/sOKMhUTGazPrYYIAGP+X7C3tFUR1gR/GwppSK3gapHPI/A
qVZr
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
