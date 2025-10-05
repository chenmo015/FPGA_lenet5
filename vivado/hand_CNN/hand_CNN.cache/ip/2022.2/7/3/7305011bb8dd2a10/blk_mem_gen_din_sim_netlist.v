// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Sep 20 14:47:09 2025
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
