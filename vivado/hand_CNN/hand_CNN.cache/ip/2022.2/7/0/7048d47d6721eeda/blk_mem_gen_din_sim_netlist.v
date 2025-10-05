// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Sep 20 14:20:58 2025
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
