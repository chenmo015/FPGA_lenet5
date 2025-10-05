// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Fri Sep 19 19:50:04 2025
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
