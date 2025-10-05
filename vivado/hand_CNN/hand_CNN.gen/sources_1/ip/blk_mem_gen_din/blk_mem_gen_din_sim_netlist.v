// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Sep 20 14:57:45 2025
// Host        : LAPTOP-LPVALG78 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/Vivado_project/hand_cnn/fpga_A35T/vivado/hand_CNN/hand_CNN.gen/sources_1/ip/blk_mem_gen_din/blk_mem_gen_din_sim_netlist.v
// Design      : blk_mem_gen_din
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tlfgg484-2L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_din,blk_mem_gen_v8_4_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module blk_mem_gen_din
   (clka,
    wea,
    addra,
    dina,
    clkb,
    enb,
    addrb,
    doutb);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [9:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [15:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [9:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [15:0]doutb;

  wire [9:0]addra;
  wire [9:0]addrb;
  wire clka;
  wire clkb;
  wire [15:0]dina;
  wire [15:0]doutb;
  wire enb;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [15:0]NLW_U0_douta_UNCONNECTED;
  wire [9:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [9:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [15:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "10" *) 
  (* C_ADDRB_WIDTH = "10" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.468539 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "0" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "blk_mem_gen_din.mem" *) 
  (* C_INIT_FILE_NAME = "blk_mem_gen_din.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "1" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "784" *) 
  (* C_READ_DEPTH_B = "784" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "16" *) 
  (* C_READ_WIDTH_B = "16" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "784" *) 
  (* C_WRITE_DEPTH_B = "784" *) 
  (* C_WRITE_MODE_A = "NO_CHANGE" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "16" *) 
  (* C_WRITE_WIDTH_B = "16" *) 
  (* C_XDEVICEFAMILY = "artix7l" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_mem_gen_din_blk_mem_gen_v8_4_5 U0
       (.addra(addra),
        .addrb(addrb),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(NLW_U0_douta_UNCONNECTED[15:0]),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(1'b0),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[9:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[9:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[15:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VHPlDkoDlWlBfBMvPBmGYmaek3s9hXXhjF28kllYPnaNm3TSnzzpXHWHc8Ye9/2L2yiQfJ1hTWou
Ia/zeQ8h9/dtr6QB5YkyW4wlb/LbMgXb+DGIXPSllNl0IMsRQIcQDbcQm1bO/nlhb+2pjxiuaQrl
DbvxoDwPs7z3LunRxsg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lmIhoX8hXuc7tNV1sXY1K2/gXL7Y7Hq73qQF7+x03UWWTRd3uhGmVQtOMVbhIW+66UkWUHiD26zL
fzqGor8bgSNGpSFyS11k4TwLQT4OfAMGO8C9Qmmh4+VENBnpS9TW+wHzCv8oUwht7xYtYRZvOvYK
F3fMppz2sBkUd1lciw98ZE/UmNkhqBuMfIYF43j45DEJ55PBhOZNg91Ls4v3qBHyBAaYPFFoMry3
d5Fw1PZyFQSEOSSpwgyds2aN0g6oIwl7zm0LJrM9VDAOxBUE50hk+oHr4jj8J8UhHQJnlEHm1Idm
rvxKygNKRvfSpa90NYxZJFYgqnrMYg+19+9aZA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VkyCjO2onoeZWEoYQ/4ue7X5mkHyTYVW9xjdoTsGS4GdP/Q64VaCZL/jr6R8DVDXPMnH7tRMrDpo
jpYBnyzSgOkfgqM+96ioC2fDyAaG4gYgGLmrBR6qK3/mxXwAZZX+GJ9R/eWXkc9h8xN+gsSSX6/M
jIQCgeT6q7PB4dWT6KY=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iub91V+TnhVlZCSLu6iKmFjix71y6/l83OPTs8uewWvkE7WcqYxEKi9fonXEkzAtWzuKwEUqnOlN
VBsNJqPUdKcd22q523mrdt89mpdosWD+hvZdO7ELhJniY5u9h49FFkubpN2JiUTcIcKEYxVNlds4
wyvaYUqbPVH5v2ooJwDdimS4GVn9HerCOgPwfshvQDNlMTxLcYju4v8BHMc5Rub9Q/ihvpQU74v2
ouZ9XIwA+C6pBLwvaqS8jE7HXOokgqJilaX/W/t+KEgiFry/txRTMU9WMD7tCN7lcfjCydmS3Lq+
3u6Hsr0S8BwNjcaDpZDnBTygUJd4JSqREnk33w==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U46EWFmKmpZGaWfyL+dokyQtJtaOYsa7HCW/+fdtw9/yHKTWFpmqKBZngBj5rPkNhtTDDCJkqsYj
tUXg1j4tgIBaCQn9B0q/aG+B3gPLrudp9hLL25mVbsfiTzdekiV2hJMmhuMoavKKPJHC6zyW7kZi
80er82OQy8h+Df/fe6TRjH9xEt3/b80tRKUMbxkLfnnkAyyf1KfOhB6/uyI4mwXuQR+DsAbzybKR
YtXpOiW72tGrXTFlzcwbHamWZefqsilVpBw6V5dh33vYKGx50xwWpj76maAkpQrOpB7zufeldJe4
W1UOEN84AZdRTLkVSxamWo/wp8nP9fiGS/ItRw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qczgIJYpE/SzErzK7eWJBGcDFEzDLm8cKbwJbPXuM6YnJxx44W+E60R3war7K2QGFAkOoCDUtDC7
SghJGF32btaDLzeKm0tQ669sBtQmMIaBrlt7I9QBkNM8zN9GL92qxNC9o3UVWMOYy5BmH8nUPgcE
O6lRubeltlrTuDe7UJQ2nEPHcXjpUJJ8dxktyW+LovBy1OxW8g4GRAsmEJsoOEg0HuDdWcc4IshJ
PvwPJ7LblELAKsdkSt65y9VaklaEm7MlH4ImlgIa74TgRmutLUbWxM1QYhGE5rAzFhGU5i3RJOdx
L3N7GGGvLMW2z9NSHbIFX+/eNII9fNJ9nZbgLA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ti1NUgDv8YPk90APMwfu/mRr38QYwAxZfv0T6zQ89YS55t2EquEGVqrEafYX6rTydLOw8le1Oucv
f2oERpSSSTih/ScZneSZmuPE/Zh2BU1Ajv0j+/+0uEWXU+5lLPbDJjnapTmJXih1MYPf0SHpZZmE
BKj2IEBI9MPZlh6bxpa5BWJnyPdAvHf+UNaMXU9+pmbtrzUVebql4mFJu45Z3+ehmFY4FBW3zXMF
44C4TlHACLwL3vHVMCVfeKhgdVDbpE+/IFhTStz7mZ9h9RKGanQcs6YDVM1R+2RKA1QT1fX4FiQc
1V+FGmrm1ujxmFGXwpfNKByVlfCY0oWhRJCYYQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
HuEXFK0NXt09xU2yxxjng1OLsT+ZEM4EhqBgpr9D2ljw2vDaMBrqEsRQTc2B9soDq3ewDduHJXBd
OGYxkPnoN6LhjULtB2nTgjcH6NxA4puZ1ZNcndDndVBo8rTW5W1OqHq6InAG0CqPpTIkuqz3ECPl
EysI++MCDfH6tIzlekxJFIJ1McJsTq5rFuLzMMcrmkBxgcayDpOcCFuzZzCczxmt/cCCIKmDybwT
OQXmOcLJoYLP4sFu6R9c6xO8i6p++crv2N3eIxZHKbek9xBBZqQM9EYuEtsbkqAs9XZpa16i5njR
BDFxTKcP6r7JgFALJE89AZhBbate5JXWp0v4ECZD18aEL17CipwcWPutNMdG1apzSPP5y59n7rMG
yxBPz1gKHc3Emkl4WcO0hjICxqmO6dMXoY8JvBSf6ry2l0sH9Ihr3Bq5WWmlhPHnoaNr5jl//vNe
KfToWtn97eoVSt1LnmXXnSpdigbHr0UIg8AdkpdkuNRaWdVicDdgSo49

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mokwst2bn6UxD6V9UdIgCIG1QQ/d0FiJqYGOTI2eHPV6YElaLjnJ8DnQmZnGS95o3x93FDOoa58C
RwYsX1fVoVtXkj1LuZq0k7q9vEe4T8xMjpkeYtIHY9k0Xhy1Lq/xRlfzGAf9fvf9e+f4r7aR/Sb/
uCZxxugG5niTwLENY1n3NthYL0jvo8Fmdw4Qg0nTCGWlVCws+09K0g9/lx6I9EcuHHemcHO3fOZG
lMc4NaPNozKwnyDMoWUkwiVxyFEPFaQLNYqzjvR+CqrWfhFLo96JWhL+eaDoNuZoBVYQtNH5ZwBL
BoO27Pw10lgcReGlZBz3BLO7T4ddynCx0+eSnw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PiP7AjOQqqouyQMoBQqgWIDhUSViq94rIvGiIJ/UKMDspM/yXw1caE8AhWHTjYckC4yLpPAz5P6s
1Z6flzDPrzVwg4e59X2cc4IMCHhedna0rDO804njcc6amRDTeLsMLTkWfvomB4xwszm2AgT+PRnB
WHd09ZUDVFjiBXT+Oa9AicgGJHrX3w823yBPuAa704kje/SzgtiDpcTU1eLmLhLW7LpEd9KIHd9s
ER7Uk9Orws0Kq9PMTqMX4hMn5K5mFakOeOURiEbUjdv5RiIJ2g/PlQXSItM8fHsBTQa6fOaJwQTI
vHwK3a8ZBHpfT1YH+n7wNiNUZwD4SFXm1QVx4g==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ul5ZfTHJwMctaNhYRortUZizYMPYRef7uYqPSuMkxsArnxI/cjGh+KRMwzV86hyp/6TXSJIjm5ec
2wX2UONdPN+DOJ84jYC4JbgJQrPnTj7ioD8uLX/WlyPcQzyF5keqFgj5eR5s13FskVWCuAWf5m9w
mhFEKFjVXDAr7gVgAJh/hL8P6Psrnf+LGfiM8JhnDepsHEYykGlpD3fzru2BGgqHWqPqFMcnyVGl
vysaIXiJz/eYKvO8RGcgd3DJAM/wPm9A0m/DWcmSnczOgTjoqkHcBg2H5uJMLvufzmjImi6LYEqq
v04ESDEN31cSUzqUYcayvMFOnI/WNsWbFIa5+Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19616)
`pragma protect data_block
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
3EmRTUHEvJs=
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
