// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Sep 20 14:57:44 2025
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
