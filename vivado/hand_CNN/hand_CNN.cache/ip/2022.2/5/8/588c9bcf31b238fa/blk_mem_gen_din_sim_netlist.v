// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Fri Sep 19 19:55:13 2025
// Host        : LAPTOP-LPVALG78 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ blk_mem_gen_din_sim_netlist.v
// Design      : blk_mem_gen_din
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tlfgg484-2L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_din,blk_mem_gen_v8_4_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_5 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19600)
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
