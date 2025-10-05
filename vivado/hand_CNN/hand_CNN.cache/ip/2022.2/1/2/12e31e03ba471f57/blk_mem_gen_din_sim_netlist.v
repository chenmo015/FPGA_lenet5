// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Mar 10 11:02:42 2025
// Host        : su54 running 64-bit major release  (build 9200)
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
    ena,
    wea,
    addra,
    dina,
    clkb,
    addrb,
    doutb);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [9:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [15:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [9:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [15:0]doutb;

  wire [9:0]addra;
  wire [9:0]addrb;
  wire clka;
  wire clkb;
  wire [15:0]dina;
  wire [15:0]doutb;
  wire ena;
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
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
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
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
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
        .ena(ena),
        .enb(1'b0),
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
ieKrKqtmo0ykDs5519wp+n/x8z09CqHy6D9rr/RNAbq2GKNYbApAwtbiwgOVib+nm5A7Ijk6jvau
nFSp2W0f2hUhiZrJ1ozqXTia34Q/NkfcySEAxBAGVNrXmLsFbLBFT48QpZ81Y9gAbNgkyd/5TY+9
7rs88F8SXHd1BkCUVqy1rM2kgb4QoATpq1jxmJZ8Df5aMfxw+rRFuc6KB4n3avCZ2ts5lhy15F7D
zUBkktglvPWIlix464e0O6zL8hlqg18ksftYuHVKhYNhf2h+rvlbpTdWkUcK47ZZX52iWMyj+Pzf
FFTatPGVxzxWgoUXmvSPMflr28U0C36zNvSaRLCArUMIQHFOLMAaUJEiz38+tLVgAvE+tDlJHVup
/9cwLavC3xJNK7ZqA0SGbt5mArzD3lfDjIag3XuLBTERH4qvEXugQqns0Qrrn7rRBKsXTO8R4UrL
YiKJDLnkL5sD0OT6vyWl69gfNmaTx4eZiy//zmSFhwmk3q4IQu6aHzsQ8vJ1jjk3oiefi4Bs6Z14
u3NMWUdvk+5JZEFHpEJ9GsgI6Z2qPeAGmm6s5IRtC+T81E1Sr1l/8gnQpgWEqtBWsShyGA8Ugqhi
+gRWuEcKgDltvFDV17mFm0ApwsQwgDkYR6aX7rt9EwyI14+pngrUe3wdk4NIuxRIJRcUdq1MKcFH
01PUAdwyWYytstRVaMYeh5SqHJToDtIacY2edizH15qbAV502X3r+JKvXbKDtXJSfTHuWNpf25yo
/zVwfed8PCTp8/n2fD4Pv0kvyVyKeKudSJaeJpJaffjVcWo2Ne+ykh2aPHSB9JTxZawU4RQRpacS
Yc0jrBQgQMnEo3M20elAEcXGx0bVBMC1zxN259CWx+7kCl9XKdm3K+OUY1KSuEbGeBAaWbmPdp+W
G5Jubo+FWuAab7N6heg8A7bXkaYuajuId9Uy1Rge9e6aXf4Mfkjr+1ZNUkMGbpBHhWyYMtmosnB+
g1Iufmt7eqQFrFTeaJy2wYBGCbwPCQpuOdRUaWWkuaNVRypkT5vo9AFCh07hCSf5ExEHjSeVqeHV
yy/Zdf/U3voOY+FRs6BheXB6ARFWUjnPccWNsYKCPJp0PCGwI1O3qNRnM8PbMWAbz5tA4x24+w3k
qGm86HZLD1xBL0eA9DvnBghNVO31+V3TSjQ0hhoer2AkVLoiP43fv6ILzKt90wveLASatWLVKOTI
F7yx8XVl3ZkBimpEOX+SlDC2IPFyN6nLLcbETOGuod5H1ZJ+bPuDJ1S+++KG9crPgewLRIyhUOHJ
a3Hnk7XmNWVXBHswG9zY/VRWyaZGzdwS8CK5DqzqSCKxh2tfDfEvIf7M9oeOrGp9Er1EFWQKgJ2j
w1eXZUcrUI0bTbEAfKY8UiLAg6exxmGlCvy41jEaszeB9A9CxPgPnfkDM8covCPAOKUT5MqixgKO
8MaUkHdpiHIB92bThIFH2Zmfi/KAPJdSG8z6ycrWvCL/o09zbMWLJ1yNAf2FyWTV7Bg693qX0132
h6lHaXePSy8Gn66vGdprXsUofF10HMlSzYqcYJkVaEtJkA/zoMm5d9Q88GL5no8tJjUGW/0KnjBe
x3Aqskv8fqUog1F61WaB/NO11hqBD3iTR3xUPX/2qybYfTMJZdYn+R6nkkMHrL5auWVtlJ0RWcsj
mkaxHZKdNGr7Dpi6TEkbRL2LpbUEB2JBRqHeoUOc4Yz/fKJCj0maYhFVCH0ijQZD/QfBRXV0gt/i
YybSPPBzdNYu3qQNwR8tpujJempz7gS++wA7h58C/P73X7RLJhXht2Ikw9CPtFKI4pyelCYZFlar
54pbhEyUv9NOFpbeCelw5wanKLadJOpZcD/eGcpVaTU3YLvVVwe9yFicTf59we9HKDqmLD/f/KZV
JLwWrmgsSpUsFBzRq9fIbUgY90B934UxxNCDQ4w9YrmsAEo4rWIiGaDAndXy3aqGtdipQ/nIPtcS
/vyNJCiAaNG1uT/QGhND10l/fWM1iaKw4x1zmIqbPRkw8mVLaJpDdlQ9tCjVQii0v5vuAMe6lg1i
d2UWTd1v5WwnKrWzdfQlW+mYBMgpFbwkL4EMEU7PMpo5+2SVfFHI2VnScg0K+vysfFm0RAznxQ5Y
RuUOSy/ZDLre+AsHgxAmamgBeIV14GilOE0K3Tef7gWs5b7WSD1s1qCjtmEO5Y2BkPcoq7p6FIuj
WKLWu+UzeYyyn7wYpyfqxqT2yhyFxoI9o3WVO4x3DEFs9VpOyOL0cRIJBHgKV3mB6G+mHy/m6+xN
ZFaEFijIOpVDXcr6Tgo5fuP1zpkw8b21PHyidjRdiCgNgNl8d3OvvfoIyUT44zgaCqgRJETn2S5o
BFDkg9ph4c8Vgxe7hSsKWIY5ISZYK2AWIXNJwkQBY620/5VOdxVHAMcdEIkQb13fx4ljQlSOfsnC
jtoINJaNrLvCNzla63uZ46+yEq/NYuVJv/5czbstV0pro2ExcLKHBIoA9w8FH8rRGTpxLGtKSJfZ
vVHPdpDZg0cvWiVV0K7Ht8Y8jsxn3N4wkyaPRMhWtJiMq0qZOhbKjzZKvVM/8U4Fm89YdUjiG757
Y0p7U2U6fOYZO60V8v4Dwa7nZqaz2XiMGuzeaJILcJCrimxq8/SY0v5Cih+0naUlAECfRh21fw83
Vo0o+x7wk4K0m0NK0AlqSTjEn1DRAjUVoMx622mgs5h6l+yJ0t8ZomTOBSW3WANHahE29Ke2aDs5
exIp1sJkuQ/43n/0MUopak+glcTYO7LPr38no0FQTWpxHZrICyagFE4xP34ksm4z2oFh8bBTIuXY
TLiaoRda7LoqisMEQm5hFYppF5YjWRy8cfHxLudJ29gJwTHlytp8IQ63FfZrdDBfvKt9H1yo2Eg3
Ic/z6/X/fDG8qNmj+qUJwB75gKE8e0OdfMOqJyj63L6cGtK/s50ol+16k7+aPF2eQI9cZEwE0Zsi
X8eUyxVUuqXqSqBZNMKdXtH/KQBqyDaPkbVBNFie0IkTgoiT+CHQq74g5YeZZh17i5hIoH59hQX5
aAmYVUccj1IJM9+wlrgxexJb04AOIt4dBtIYWO6ph/o0Kab60K0vPdeZ/DbIkbp3i9Gt+gBniYGq
CgWjH/Y5E0ERIePPnsg/P4vVDMGIdQrgHY2YAxXeysdIzMqeQ0ffx2VHtZ0UYUjhkafZoJJAIFYO
i4qYvEP6EMhfrlRcI9wVqxKYJHlkaQ4EVHBV49dAowGLtsI7o6Oddvlrdtu7H3T7QBgHQ6AG4BVv
5vlmoWigk978MtmWc5mXpXpqnrdwr+OJrSSKmpHpEqR18s42GzK2PZE9R6JdwYoTwcmFl5cyj4lR
8iloXpcqvOLPbHRaGLk2SGfvIVHkgqkcfk/uiMW3Nbw5OX98OJjcqxyyTYm8TWHtexNuirsYb8hc
HhNsfMSB0/FtbgDQbdWlj5wFPJVFi82zxUmc1NhQ+F14Be/sWl43H1O4X7LbchLxqnlnM22QUdq5
Fr6OGnLbNFGDytAF+p1Eas+P8xq2laoAnja4JqODE99dd4tSbNmpQow6eXi/df//izhyeI4J0nZf
jEgYQdiSRfuduSTHT5eUS42UP4TiH5bq+AkrXorc+HtbdItotEkuFhr4yAeoqTw5Kr0PR5ngUCcI
bSWzUZQNqPqfBAYpzO0MwkSoweksuR9SD5KV9QlYzqsxShmYbT5pZT8JQqqPOXOx+RiMv/SPwIZl
GgfaYRa0hOvvWlO5cjbFlxOeqXOgMV0I3Ao4pltIba9+gde7/4DZUy2d/LpP9uNKIDQKMi/xoUq8
waM4WsldMAgyFN92R3V5UdpnAI9qoIIyYrjJr/7BDUyxLzo1McRvpYtPZhiH/g42zilrza1H8yrf
rSxZjwFMM+a/qyi/Aq63+5SY4l9+eZirU2/XmQZOs9usdKWQJ3s0hFe2pbcciLQrDjIewA7925BH
91Dm9+GGMQBTnqUbYP+kOgvHYDtwBrmbL7Kr7c1YRCL4abmlM3BoZe3vvLItwz2qergxC2KJiffH
yasPYEwIgII9dzj0w0sT1rpoctTTG7fFlcZO+9jU5apGvwGPonbeCdHsK0FByCq9NUIlDhQ+GH4r
Wo0XUvtUHSciShPTN11G5ISRsBxsZV1IzGebklUj7RQ5PDS7A1NAAfX6ZYAFX5XveJadF4bzzS3/
JT0pn1MYtUL2ZT44czq3QBZW4Jn/hPjPQssyNmZN8p9vzFC6YPmsDsSd4cXN/cvQeybuHO+E607Y
8PiGHwfHOAuyLBt4imgHx8cvWASTPnHWeG+PiVhEDtYxrmsLpAqp23vDKPoHz7KndGrKOu5xj3/S
rirKaWYiJV3rpgZiCz8nZdwi6rThwMx5MjgzTPB97J1JC9nVHNwh1MmRxxjFvbv5cei9mrmxaaxu
xxF6CmQbdGjwl1Ie1Z4lrvNH41pXFU+2G/q0iis3YYt861/B8SFaHeSUFaLDkAmOpAspDWsBLS+K
NuIf1EF8WDlWfAV6LM8SXbrMvVMNPzZVTpoWOuf4gu6JilModlX3nUFNOJwnBus0AcrlZEtjt1ii
v99S3s75KM+8eWqvY9dNLZPPL4hiNOITVDnop5PCLqucY8huGyEyS3NOLSM6r7jQJ0Uk0RKBKM6m
S4UBTTFotcGA4kAUffmubT5kZ3eRZAOF35964G6x+gQiEqxhgk5IDP9YbmCMkcdkLbTHAHPaKNmj
cT215XP33+aE2kOmmqGgqSm0/6V1O1FAj+qKGqp1hUC95dErSHHToE9LD0L/LrJI6bUEIinFYe8d
/vwjuYWoC6LdN4vVnrH+v5Xe4CRUcRVjFBzNEmMI0UZzxu2I1RjW9juoQxXVYUdiksl4gCKxv/w/
9/j7tLrelyPbwet+cK1WxE7UMb8hQ/5qjonpiEkXYY1iAnikTQDTuS76gjFcdfCDsU8wG1hTivUn
bK7dcmh/Me+56htshRg0DemfU2Z7VlW6CKKIb5Xf5Q0OMkh5a1Je3FLxCz6selm7k9bxRXQqZWPR
me0S9qzvc+W69m+1+uVX+sx2T3mhAsb6Yszd91P7kMQW1JtdA7TDeLNUI302gBaiNpZC3NfKmKM2
uJ6yI4nKI46fMJT4leswYw1x9KIIDhG7rOpVuraTHbRjYYUCCdGBEUuR1xbvO5o1NZf13VWyN13e
P8LTYNGQcxUysLvBaYJ+7/E8qpOZtFks1zDnGeCS1PSpfkgkD8dmA2S493LblqM1zP6SWKTJYIzx
ffkjPW+Dgw3IJ1nVGU4opIDJGBiFC3UoZUl3ylVeUhydUa9VSFKY5Aps6d3REwTv9+oXAOLrxEcQ
Ach06sL2Alubo+T6DW4t6TgS+Ec4bnFQ/xqMAU9K6ccIDM//m32pztEDviFv88DLKYiw7mqBZ0A1
Uwd9RE+9eSE5KCovZom1vMEDPIlUa8FL7LZoxZVs4acWtwFPZPr9VwI2iLme9NIshRGLmBSe/G2F
k2uUahXmXqrp+KpJ/nqWxP9dDKnOglf+SDJEA4VZdlsACMPy3wgRokyJ1ibr4FzNEpCZJyKtq79u
/nH89L/NQmxvChFRgSFcHNvEU7+Bls2NjGbTh5f/bEjSF/zwUe943sF/x9NZvlZYsrWqARhTWS5I
ULc32IoPwyq33XHOyvvdtHLhWaDjuies6S0h28LXODAn8NTZhhn4dRyAWjkeu8/EHvYOlCKGPCFL
eHoYan5LUPM86/dKRrIqMOQyMc5wD3Sal8uM2PFhjIEPGPNgx/RdQkgYqtVVX8vzKuihPBYUB1yw
rm/Ig8CPeEOuhEo/bh5/1anCLSuxbuRt5MF/4sIEXEfymQoanzi9UUTmCEVmJvETDQGzc0s/7Wkg
3YB/BXX/NiqvpI3pQvo1Pi6EiUX6V2g2vwvkfWOjr1Tg2b8TMzFzrUkydsfUsyZ4DlNOnkjtsDcH
PzhnfVAgqAigtUu6yAos90hXzQY0H/Ms7fXkhdOTC56m98NcC3HSmhbXDv1MFow0g+LLnd9Gkvb1
DSw5iWuO8Fxextxzmz1uDhNpG/zcLlQ31crZ4kvC/AMEQ6ngoKkmjMOSYCZUQ6SU29t+MjxK0E/d
qf7ufl1DxnMMoMMo0C3YbGj4DV8/TiEIbD/TECOywJE4FBl97eMKFZYufIUgZdhc4gLq+RQaRoZm
FWlLz1pLwMtPYHp2MOT0WdDHwaXK9q4+v4/NZ/yRi8WhiuykQi21AQQ0vNaudxUzNhOj/GMq4X/4
MdzMK2rh6axThjkZFdymyJvPn9wO0aRQY4j9kb36DKL0Llp7ZKBir91kPLTrh8qMnzTAMcj31oUV
KkYSUQNc97fjxrtuRSjCLL9QJ3gREb+fPN/0Fn0V5vMyvurNImKREfKpv6ThtsnCq6EfUyVwS3iI
drDmZMbBZ6LD4DVeiQE7BghAbrn9UlcgPrUUoyJxQEUAIglnAOGuoPXDqLyHtufHMwNXPifcuMCO
pqUqkD2kj/PRcAW2Lmzv3KOVNbBUWhqdAVMO+KkOjvAmv60vlkcRIOISkyaHfiwtVpmiofyJkOos
MAKlR6qZ44P7sc8sEY5Heoyot3LLx7fJOLGKiSfdqnygNxPB8kB3Mu52qgpM+sF4umrUjD2If+Pb
IQasoyPN0a0eW44JRUfnxS+zFI6vcJA7pBcDzq8JY4fp+LNGq4FK4bv8PI7GnCXVs/SXpnDka+SR
2shK4PVQCFC/2bnbfPvaSf6bAzKGIblhzjz5aW9n0YTcBRD6jgDjeMXx/jbbTRkr9u2L9B6zaGpO
7IKunzM/XHThgAUc5oDGmex5UTaVuat8LAExuEerd26D2WELmMF5F/7eV348b1HOiuOTIjpjJpY3
NL0Ye8+00VwW1BLdc1fmAcNgbscdVYMGSkHB9GV4pQOfZ2oSX9THx/JHiEODUf+7f4+RVI+p2eAf
UsFMry0mMg68iVv8jc8JxQomitgjatV2+WaK+wilvrL8vAl+P2mno726VEvbiAEeIZzuxfwVqt5d
WFJw+3Vv51a2Dc9pMVw3nLVm+jMrPoM/xbJ/j9dXEjL/E9XMg0X6L+Un+uxWnzHPxLM4Prfjs3zV
WwqPIgl2a5SE5QewgXSSp3wS1hTeeDuOvyIxVmc3i2ffemqgZb9MMooYKlzPQWEYtsTDQPmz/lnS
NNN1SnrnuBqfRWMWcCeNyokclQy9t0K1JEWDYbZ6nadfsUOv6IUtBbwzNlwM8G685gZpOZbChA7i
af945L8ySGANs5fqU961rYBkAQJMMeskJjXodc8v2jfK850H13AHPnT8+4AMuM8UChztWcA5ihjR
fjZJHJbH7wA5swOMte5kupshWgjb/rDtQl5Kz0hzF2hBzcIzVqbsHvghcR1r/+Rxcmy6mL3Pplw7
b+lMzMwbNLfKALm+IlEmI5MOz3bClAsPJXrIUJk1ic3iN68qB2hde3vX5BBNPIG4OFn/DjYwYHpX
uap26o9AXpWkujmXQFVgWOIm+UtE6nOuwz6bd8+0UK6TLAwzDCi76l28T9Yylq4Fr37vJj7vLz4c
Ihn50AfF4FYHFVmIzwFlMOHBH0kXLnpqx6if2cW8Lgi5+7JjwM+dQUNc/5XgfMgFfY1Zw86JBRDA
pwewUAkYwg35j3seANi5quX4123EJ+2kkf7qqz34gU3XVb7IOPSBaQxqSU0NQF2ZyDFqfiA3L/T4
8de1r3HWnDFDynVFxnltBK+Q+MAJWukjfqW8X4zYgbzVmSNdvpgHqxkJmM5tBD7E4QvJOQPZZtOr
bDvTZ2MzOFT/B2oGZ5ErcjB1UkNAPeKHt36JXLFx7Kgd0pTwVQv5EQSGqcFfLkOM0XyZQiVwYmJr
jeJAuShAYCw5pnlK/twGEd1q7tqjhMNdzF4AwYyoGYuW+LuDU4gzSU+DeROpdHEfvRtZB9IkNkej
qvcAbelD34Se3rGw+Ue4DQEvoWZPB8GtrzPUXlx1046k8TiwJbuKNCMro/TAUU2ET0/UZ1PTraUF
uDpTU6sp6/B1FpNHw6F24N1ZWzTsNQ6jZAN1ABM4g9Pqm2dAe+iOA9e3qdHYJhyjOBzMt4F7/TJk
3TpTTOjMW1MF0biaMK9aoc6zN/5ksL1Zz6b8vS52uMT53pUuQuiEit6QB9sgMhI7kQ5cpHzNAGK2
SSJgcrK+Zn2Kg+S+OMSN32q9vU8F5lMHCDUnSJHRY7B/Kv6fEz5N8oJtAaYr9jQoiQBlAXqqdqUL
vOjkl7wVGC3EGlE2/TVA/XWoKsCkHE0Etp1oUVUVPdfFQuF4A9tHljRZy2jIqX4MlMQusTh+q6Vt
adiWTjPdeQ2/afxYLcgd39wmtdbtJy7gTiSGsMiu9l63sCf7IdDh6J87AZzEMigtitPzj6YSO34Q
LhNfwHO3DjQJPZaXyiRg3bn7oCzoRArewolxrJ+SHc9aw5uSkz8IfKOI6Sf2MFWUrvdVrkb8kp44
89DqiJ6EZvjon7wkZTnVK9Wzm+oOhv49WnF9p0x1Aa0ys+DC5FZfUTKaP8+bk1e3qA4jQ9/0cA1a
tvdMho8l/+/LZ2c570LKxPZymiBUC5OaS0K5rhAF9/HChWdYodIqet2FNGBxUX5+C8xUA6c6+P1M
p0qyTRRM1HoUfA/Qb6j/4tWcpG6PRG6PXEgOKkgQvPuUrluSnLTEYyY867UqTMp5z2PMD6vPQzlr
Z5wxZlY3ke72s3XpgVdIHYYXHcDt7bADtU+9/kxkwYzjNo6HOWmEPNMZJRFzEUWLk2+RbaKzFRms
exKB0f+2FaWfV13lEJCjeHojr96Zv1Y8k9Ph5hQWBo24UtJNqB8CtIX8gIrZCtczYZPPkF9pnteE
xmp6lq7PrFZJ/ga9ThMkGjpP05U4y+uL2Laz+bsn6TyxLZaaDc9FPTyCJ0xergD9hFpv8hgzzIO4
gLCmr/BPyCeUrRpE7YbQOFpWQ8yEBvv8kxROfMpoM44UUn75AqLsIQVutTbCY5Ulqo9qV0r6iyjw
ie87Qvchdn6eMyCVkzOZUsuy8BJpsCGmnGmuW9j9ctCmDmZTyH11ttOEanxKa20DKsaFw8dVryrr
YXIY4dBCwje4TLLySGRNorReW5nI2gBGcyTUsB02unSfoWBAG6OxygAwl3h97CU5tU6juARFyvf9
su5HT5T+24fnwlbicH5SEuD19R0S1+zA7QSSf60LkVu+5ofu+zL98wS3L3uuhL0dlTpvfYPwIrYi
mJXVtniHLjoUHtTCEH2FG2tPn1k0dhb3bZjmSbymZ+qFFoz+VMidNGn3PxnVO9xm1ZM3hN3AJ9i7
Ag+chA2tpBrITmq4FtW8M7PnsUppdzV1qqF5RHCLP9g5h7Aj1JY9eXP7rQpKRrNT2QpLsj08LzI2
Zsq0aDgenQaeo97Ho9mYu4/feVvifGB/qZu31qwgg0lfRVD9HZK5PTQQgNS0awFeZsaWXFZsa7Ae
KKT7qyRscmbynaCaGThAjtN4KzzTf97Pqbl4jKT/ZW3hQ3DsEJ6inj1HWhqUmMNGBMXRjepfjR/p
akmvZTOi7ZQUMuZqSyJaEmnRPGrqtoukUtw1OZS2U7z7gU2hLFuVgoLjsv6+LnhllRuS6HWd7mjI
vQDcf07Pe7+vrFl/REvOj63UgedqIPATZX6aRbu6hoq/JsDFiohj5btfUvNUeU2TEIGMGnYcVgmD
JN2La5fpMNph4iCjzWMKXnnQiF4DbqtrS2S7U8Lc6MpgpyysuooDHofqLOxaxNOlcbv2XUvJzcZ4
8WJ4n1mqo3gJOst4eJL/05cMJ1h8VZfGXiz/K6JrDFHVOiBE8CymdDWErb47jMqXD7nazr7FlM2l
djQRlvxTxlySTYE+e5LH0GnENJDNnZTk2X3I7Bdw2HRS6q1kOkIypCipwWLqC2DzbEG6OuVg9I+B
GvmygH5SUH3ZOUnsUbTRCPJO7ieLXvkIcVrPUYarJQg1jMZvLAnPYJL0xZVOUie2qtQdCZfixw9d
2E9DdVLz+Rhp6i9rfkRU7Bgi+FtUgh1RLvbjbBU7zN+MZK+SIE/aARtq1VgQC9mNLfAY1UT02RQC
FGtOPTKdKMwrbTkf/X3TSQMYIloAei5PM3KZ6AHw/Yi11apC8IxHZ+x1haZHEBUvBmI6ea5Sel7y
6sFKHYTgyLlHA89AMcvuO0Nhcf/LeQq0QJ3nO2GkFePKhdSNBTdwJJU9afv1YPmo9c9befGkBnti
ciF8zERYyG2d+4nrBUrP5zrgMdksClYjAShDtUoQjB0LesWGoanSXm9I6QRbNpoj8T22EoWuLYon
Xn2S08+DhzlLYP9d9affedYB2frQt6omodLFye2sUy8otzYtKDIkNOBEpZK0ZTFMjm/1KYZn0fix
9xzlr3eajnEGy+rkh3I3NwqCtW+huJyfpb/U6mxhvhGGcRcRp9fNXtbdxvM0tZ1Qi8R+aLB2z7wI
TJunLYJjOMvQ8Evm4Rk07UEmG0kUvTLpxQbLH2uitNmsqjd6QjjFwBLonh983Qabh7VsLnhGFD9V
pxYwdS26CL4i+ZnFpQuMtzZjc7mkVskhxlE0rigVHlBrRiyXdzhQYxlBC2R+Uu9WYe/ElEnvginy
iKCndh7bK9B432THG+6DXrnvoRld5W88ScxpWwMEw6jdfhFabXyz8tbaLkDlUdTxlI5TBWA3BA/Q
cQqSXHO4GWwtxHRMP0mKO1kdkmEL4Dvywtp6diBZHmIYcrKW9ORenAnh1896UmSVtMGIiIx1Ayb7
CoJVpki9P4OAP2iKDuNHc7UaP/EP/iIoBQ3RvbUGHxMXwpmo/ABnGMpB/S7usRWqyoIHvl7cYNir
s2WniGDEo9wWEQlXzV5zYmWHC5pzQe3xNJRSVXGnWS4OFM0ih04nLCPAYcPD8ngTzQtnWlroN514
bWH98D5Ivc+mrVJGkwCWJ7xCWOnoBYQ3GcR0bUvS3pW8HtLhOmVmw1b5B5HrR/NPw7HrsEqrR97d
e9X8MExaRG6OfuwtCHBeu2mqq++vVS5+OpCuCatYT93TDPdu11ThjggZ8ia7fBmjRAEmoNCdWLEF
48lSmKwiODWJA8AsEDdjySP+gcqx10eFzy9n63Z9juL6xthYWhydVITCjVPp3XAzxF2AeDjdLRC2
RqmHf8f1i0Dr0ft2ViCH/kgpa5CHPOR9C9vj6drP0RAgSgZMXf1ysIN7Bus7EsXzpPAXUHlhY1zl
WWbNCVPycy7l4vTlBrWoQpA4Rn6fs/LyNhGJZv15G8WcH1dVV3El2jQJcmNOHakNWGUBaqqN4tUi
eydn9ntk5umLHDVzf2nXt9fsn9mcL7XzYw9rA841dJf4ikBNd9pbZVep3vF53cOV2x3ziX393FDc
Ch/Flektwet7fT3NpL1MXs92Q4kYXf4Ypl8V0uPgMccfX8+Aw4lrXwB4dd8Ecun8b2kBGWJIDpYd
e+fDJxKRl8c7PQyHKSlMKhxJ+XyNqn+K/klQXbyl9XJnXYj0+YkA7Nf8mgMnap9EplPvms6w0cYw
cTYYKBHapIL+zkbqWNJUP3ZbBnvSx/cc5/cpMgVkVZ+XEwUB0tO7r+8n6T99bOhYzfRr7NyvofUH
ESEX41LJGh0HPnqhfC4NAmfwjYXajMwSLk+3ysgYMhI5PMQ68c/9oNNnN7W68D/2AIy3+e4RCCyp
bYhdNrSuQszQs1yCXru/vPl0WIKSKHo3cqHjPVzydccRb5EkmWjRp0/XeeNO0QOh7qvCOiGiySg9
258llRIMAG0OsW8O/FXxPqRBmgGdb3Q9IRtBMvUhckwXJCHkwYZWUJjD5J/kLmGVcfd1Vi2qpW9V
kadXb3iA/IT0aOC9EZLD8DyEwlpio2jcO+SQc1iBMMEg/RvdOB88LFVL2bqa5xKy8J2YkUkJMJSe
Y16azeEuCOW9yz6DPhxqpxoYZylwRO9yCA5pJSC22CTAxdL2Nu8768zjiIoMoOmqCvN5Z64UKxsP
D+ctzST92eRJ3q45IqSAXPiTf3IQJK9DvNhKA0D1F2HkqArjSIeIGxlK3Na+LQTNyDWXbOAIXHYB
YzSoIS6sLJ/6qkbr73UtVgy2mw4cS0pYb7mjzf0ZXNW6U6sxftQ6fRqwz29iPJ/Xs6gOrWLFzQOS
H9XdEsIbQOR62J3fpDDtTnMQDnPLWDjwLtVT2fJ/KdbaJG9m4EUqeadERKJnKUO8Ys+DvxnJcW4P
nwFXUlaCnTMBN7Pm++oSKZ9eMNF+Q9zxY8WCjeM0z576C9z4ip20yqUJvjS6O2CAsKS29UM3+ciR
aflJLxs7AmI+qwzcvI6pw8RJrlOd0TDN+6M17HOLPEtOjkt2GsDfeICX7NeIbWJRcu7caDz6sJbu
ktB19jL/r75Bh+quZ6+0AkapRRoaKArKw31avL7XCTJ+2koUOMg7FweVRn1LwT8sn8En2b4fAu2g
MQ2w46+owMtsNbX9gtgOqKEQAUvCs/9iBzeq8K+oyLeiEdpS3qE/A7DNeuLW0oihsc7tIF+IcSwp
bBP0LFuX8EBKHjjRKacVfl0UN5ZkTLK3gVbGva3SFhN9vFfvKPISEEjQ2/yAx8wUDevXRewGMpAM
xDsYj9bBy5v49mlfGsEF5SV86NGCGtrT4vixEHHGMKoXaiefHSCZ+e8jMXtz4TBjxU5eItjyxDcV
vkw8wA5+V4JSx3VVrsR2wVi2Px6O8D3RxS4PHX+SOWpuMVP6AoIjXkZ32dIrUd4ZpjN5TAYWMkeX
pmqrdW1I+0qHyUfLcCAtnbixlhQ1KQPs59F/1wgUNYhhHIRXv7wI7DsoKN8DMx9pamhAZUuWmWYi
B7CxTa8gSvzwsYnwfXLtMQjdh1KGgOe1zWk3rwv9CWYgs4W7b6Nmz/+mUGkewUkbNFnR+fawGmRy
Dg7Ivo6CD/Hxz3W+jqzJP2UVVlsoSh6lssaKSjt4gnSiqA0hy9nuPLIIh+7hAmI71Te5LGTdrHp3
VpwkRqju90p7I8vuQQOrv+I/Ob/lUqdkf/d/qWZb/2ggLgGUqBWVdETWq1+vndk8N+NcPFbkp0ZG
rhyVNbesYJmaWWk9K7bFU0I72ukD8f46zecb+0pQgDdxD5optdhswDVaaKoQwB/NTzs5/QauJJGz
cNxT/tx8Y1MFWpYJSPDzOOF4pVm+KDpDIgBkpmfgFYsWyYUDe2syQYEMw5DWz6xvAFZjllXo8UY6
FMSM0iyskv5KfLjYXGn5WzP4v+Nh66SrFpE9sZGx3BQcBDtpY7DfmqVMF6jpEB7W1uan55cJYmiq
zN9iJqnu5VUF74g4jXCAKqcjDsbMaC5BvjT3X/h2xpv8IycXSvP4snhPnafEWEB5ApTYNgIMGKor
OMWplNpjE7gx3mF1Ms+QJO2zDHyWNSTtyR4BYgqFHZYYozuHfZXP5n2ahsWpBPDcuOIphBTwtwaC
yAKBjCZA43gEXi8L+qiJehD531FL9skcD3ZPYdSM1vBvBUDN28XJxw6E7MmoPqnxV0QDfQSsnh9E
7Ag67tAb2CnH1ajTXBKo+mHZXmXWycX/h6nIyD1u7BdVQCAGd8WE7kes0btiw0fB7GLaCUtuPMoi
qvvyFoWSoKtPj+w7f5CHKMvBK7XOGCsyvRmdGilE33DQHVsAk4DWPnd8uFJLus1EOXNQ11Emj+DE
b95tPv8Vc8CYcK6p/kImu3ejwj2h5n06mwjVh6w2Zqvgy/NOnNVTlETBLZxgW98C/LhQroC0/24Q
vDCF476QB+Xe6VDwZCiaXOAwsv5NMoHt9t4FnaQhu90hxB010tb1pVB2QGigF3S3kGJ2n0b2kGQ3
a48G7+xv9vrI/TpDeZ1+h1fXuCFk2aj9wD76Db65Y16jgFi9mykZ+uvYZKiM/yZ50TzmlPoMC7U/
u7oWs49cXNgZxG9ibjQGGNv01X0W3unu34S2lqaFXHJWNir4eZyJy0bjg063zj83HOxthKBDXRcs
RSgE8xmH1h13USJ5sOrNI3KvP0YwDl7jRPXanhr22nUFXQOyWf5cj6fvT/3OGDe7010lpWXEUkj+
ly5sUjauLB9iVb8u2KdqHq0oC+M4O/fzEeacubzlwbuu8fDcCoD8Q1Pwe+BMwZ86e6TIiGyub2j8
O/C3UvDVNe94P+gpGsH7ZUxnf8AujmPzRb14WEA+9wNYiTot5tPtb5QhCBJ0RozexNdbNuyaNfss
6y6M3nru67Iph9EmBZ7E9/oTcDkW6mBRejxDLUmMJhMvL3+lLunzdmhMMNM6ySXs8W48ef7KCdaP
g4fmLwwC9hltadSLoKyb+n3xdwq8ZEJjBGcPQy3lssaVBT/ftzyXuCVaRbwtILRU7dxqlVj7Sumi
YCLxKrzY9Xfcmu6p36i8B1uSmjnxzgMSjlHDt3X+br96TrB8ufN75RVE0s8XwL1dlSO2jzCM0sZT
5dVsoTiwOyjhlDC5t+ABuFoqJS2xPZWz9SnsHart+X93/QBOfmu1Ad27NO3vUIluNZ6s6o0nsARo
oEm6oXqxH6wsrR36Zv6RuctDcnji9b+jXh0KZQRjemyYv0nrYYXOdJbax4d7uNBWbIxgj2FvzmHl
p+vsMfYVO15/Ud4h2e1jFb4GjmZt22xkgz8c8nhe26P3nlfNLGeSdY0thBKglmcpxpMXNEkhzsjI
TCFOsWaQ/FieD9QZgfiqZAOEHrHw+HDCAzclHAX2isWkEjaaBacY3xfs/sSnN56qThuRRUA3X0Vq
1rC/TOEXB/+hhh0OwnIqGq0iByt7av6BFI5Kk/tXOH7kghD3QV90KFayPgRRBVzrItjvP5aYW1Ad
PV85B6hIoWamZRJJni+b2DAnRhCH9DIKQVPe6BV5duzP+lnS8ZS/B9e4PJJBDX8IskZd6LTaTgih
esUbxtVdh8+dw+X7Cj2SnA3UolcXu3EJqa6K6UWlxQAtcr1D/FAnBwcHEG+Ctl0R2dVqeZ5cz4Yo
OtDrbom7rU1cJrTrKQUX5M/wv/O7nVzhb1uwHciSFK1d9M+IIbQY3LmNx4QzyUtPqqJbsBFRy5yR
X1K4yZ0MFqmgrUtfnbnAsunm8KZ/tJvtK1eVi788EGTMoeUqwXjKCZCtcIiiVsbP/nxl1aIgq9Us
6O8gZLTKc2jVG37tP/pnvJoncT+P+Npe1CRMyQuqpoCVo3dMZicvsjEanuEZ5ilHfBNp39v2tEmL
MOfhCxjue0au1gqfM7FEjg+CgkkIbXy1Cy9ioXwPTop4UJGYdB7fvghgOmAJn8uVAyN6tf/TtwRd
6LRS9FqlIkIl6i/FYenFyxFBonPqs3rC9Kpoh/I3Q+jHlFrpVQJfwVruv6EisoTPi+tJg3Ul5xdf
HYEP/NZHtcreRvavuQFstba32uVJtrgRYOM9U1V6JCyul+AM5FXSsJ3g3WrXEpKvizDnLC0W96z6
NSjttKPAVJdAMRnPE+oY3UGsBw9W9184ZpXhASXKd6Jax+dxmO4+PpF0o4+L6Xny+Qqss3Pc/PsB
60ZH/kLMFTZaQXWV5ei8fAeOZSRXakXC/ImhyiCmSVWGEiawLmiVRC+sKqq025hz0GYw7DkML8mV
HcECuNts3IJsd7hrx4cSBWlAx1Npvo4+M9F2Akb7uewMOhDMt0irwzACK9dqV9vVUOq8+VCmOKiL
Xpe3+8/04prxBvKhuRLia97ZI0nQ+w6WrQ2b7QRgSuwpRDnUWqUbJVWl49Jk8J3i4nbkKoR+8ym6
sgiv07kkMlsaDqKq1ThSZCwIalaHO8d3jI5YVV5zSVXBoWXLSH7urgmh0VbesRMi/wCNRulhr43l
oz8ZdERRgV3KX7mozYjLTDSOPDjw8X2bG5L4Bu6Iu/HyuXAr3K1UZWBzMKGK4bvb/fPigel/3Tjv
2R96J2mkAMMJXE2gAn2wVZtJe7QTtvsNlMgaH8TrffJ+xEsZgk8IcJ/+H4MckoXDkvkDVAfhh78S
ykVLv7vIn9/BRDS0a0buKcHIroZIdUCt9RG1fG+8aN8pmo3zdZcbAuAytn7ynx8G/IL9UogKyMbq
sot+D9bPKx5uew4Z9IGrSQTHRrfgh0A9sKT0GeQvUBTc3sdqmJContpuJG2Q5ZKE9Ghtr/NfzM95
AQkup4WoaLi3Xwd9sY9Tpd9/n/KPe8hDgHqEllvl0Le2NOvHKxAWavfbH+AGhxdXwAPTYZkbKXb0
EYvw613xE88Gmq3AHhF8Mf12USEFP1fVuHNLZDuoQVgUnM/xWdkCtGRrv32F7ycTHLIxG4Iv/W0d
ISgTRAr1oNRGxQok2YI5XLxpsyq1953CTRjCClCETjb+Ohy+ZCDmqzuwF0AFCgsHoPWEvtbXQn8H
Y8zXeUj65/bARnXovOkOCx8+8M5+KKyvHdPXE5fAzxXiTA5L+BcACCF0NVsTB5OF76V+sL21U7By
pnF3itx/VG/6Cpe2f+v4ZSsxJU/fVPjFQAtAV1T1KiU5t5Fh/iVVyZQTAlKtErtOf2T2yMWypY+/
Xm4Qobgq7GYNcoXkX3cdiYywRS4PfFluKgzvHNUWMJ05eTLGQ/hJzVl+hkhotKoOH7z5fxEWVGNl
KscJCoSoy5hp5clvSgZZY6fEUgxC2w6WpJZnTvcD6FUJ1RZCbpRcKqV6yiw6DjgUtsTwS4Tu1/Gq
ODEncX9zrhcwXGGk8mCaw6+JIVnRJRXJn5bKiNbmjexVSJrHj12MMWinTvnzjxA0HbVhQ1+ur3IC
ba/Oix7/+qckB6Q5DnNTMiVoBSmDmi3KHgcmWWp8z5RPEd+MJoS2/FXMkPGls/270cQtEunaT40e
o8p2C6nU6pyvq1cZTveeyGt+eNSuSUfZ4kF3bxAji4huAossqUSXeN4y03YymDLDy+98XlecJhbW
pTDxdWk4b5IX0J074ezLXLGHpRDT1gttIshxNsim9xBIKlFZCQESSKEPCfTF55GO0aOX8uTUaCco
RgqaUphW+8MzW0//QHlSz9Ys+P4QsO2AYqFeeA78lpU3toubfbiCjp6Zi5/NjpPo659uwLQpxhI/
LowTi0zdh5jF02OVrZmue3+aX4FMgHEmlM6TNeOJO6RPMKYBR7BKdITLLjojLlBhSK3CB8mBM4h7
+83F2bqzhxY9c7EkllJ2/tGoEYfn28VKWXpfzcivjwVgejgXxWai70HktPl7ZxGyE+K+bRjMUtlQ
jcUoESCOLL3hO36pAXX/tzN+Wu+zWW6Jtm5y7Dq47T1KfIpDo4rm88K6Dtl6N1Kk9huCwE8hUekg
rNnGcnaeI9pFPcp1Tu0cL6qRhDQp34JCqfA7lg2pMFxv8tmP2KSrLm5ol5SkJDMu8Ay+rq+zxCCk
Tw+ygrfsjF8cn9qU6DgN6NzayGfErhm1dbEFsZ2IjKXqCF1Lk2Z77RjkymM7vD6B6d5sniHntR7B
u7Z2kxU7pcgnAG1GTxRagxb3L81o24dMdoLXapXDWv44vaNkMGjtXZw/Rf9aaLwnGsOYDXYtT0pZ
sqMXfJmxSDcgYc7opvjQ/ltDzcBBXJWHt3fEkK4y32GUMkLTSqqO+tGgPYDVgARYyx3ZaopbQQ5O
mglsGdLlLrm5BArA1pR/07ZM3v2B/TIf3H9N8vwAA1C+6mo91vPJ0F8SthwkwiNELS4y3I4WAe/n
wgFLNdxuYaPU7QHrn7urOlYquyuuIxJgov5ztC1kE9FZLqaUWzVbA0JF2WPKsU72MW+Rws0lgG6L
doFGdy6uTEvbQPu1NARRqxfDVcr7X+pWe8KHhN1wCPABUpz0y6ks29dgNs/NqfZfzEuoxa3leHHn
7EKRhZApCFp9z2/u02S/Sj5e1UNBuInOdCIYL6+67Ri9W1ASX6aJbcn9njSgdUSbRgnCxcoBLG8B
gzZ3so3g8egYK4b2YKMkuS+D4yNk7C6o4UyctJwXLCKKWg3MG28t1kA0mtGxLCqx0yzd4ayRLKHl
vmqKIF+k/C5jIBFMSoSgaQPT3I5S5OqGV3HPgrLym/vdM0B9oBU4ke1RUkwr+t5L/CtDai7WULrr
vEP9TF3Dovk4fXYawuguD7VFbUduDx6ri9Eg/rbNeSIVTxJYNlOQC8RAXdPWHcNAmLgGQkty//l+
XMKimPpiacfhDXmSMO3f0BuY5o4rlCi2W6tuNyFq8vwF0OIzBAenUmMa02ruSvMUWdUJfOIxtjnO
6TK1v0iswrXzDccAe0+CNLAzW+Xwyfxu5BUQg3oqAf/qRnexXmFELcd1FNJQCdZMCyJ3BibyScXG
0eatYO1HEUoZmHePupO+cACb21pREJ/gtHciMfOSOuFUWlbW2A0OsJ4ntufFNHGQsWPGRbyfypno
twwp+xukIjZ2bj2kWXMxYG2A6WL0y3drut45PkjNd49KmEbvj0GgfhMHZoX/dEU6efC8udnEOfb1
0rqSWvfB+ui/FaKp2Bv+QTxZcFpXLjI8BzjPInt348kEnWd/8LTRQ7A64paCYAXm0FyH8QG8uq2G
fTFL5tXUcCGcqTjclXkQeBLEEqrx2Ajh3/W/qL5ISXv5I7cC77bwuRZNV/CqE1Jh27v/lpQQ8qFU
4hdvNCdj2cHCsYqRkTI7CVOWcwDqc9koKzhrmld37BvyDI4qUp1FGkqGA5Z+rpN5jYkUy3yFDAyd
oHsl6GFfXznSB3LhsfV8lPUFQTrqW5axgKDqOH42HZGWEkDIp8XDR6x1mbj6SNlyfRac2RkgI2qE
POuReFJi5V+cEY5F6vFYnOa3KwFkhQBrha3llMveFPyELdMi1/ldWLcJ1I4FC8SxmYnocgyhAxTr
JBd4ScAApJuvVztg+DqB0NqHLJY5eQFawC3evV8+MsFN6S+yHtGnEEU9rp/E2KC9zGXTdJ+oOugK
tL//jyPozROGdpPKs9jSfumSsdBmSs9QJDeH3TwAYlQ2etj6HgKZJ/5PVwrBeJPX67DIw0+9vVdL
Tbhm6UUCpQC+nOkYMifk8i99jzDp8iHV8ywLLZBrOOy9k6a3mnzMTUrY0F8NvEzpUbyLvqrSxpdg
9P0zTJY//InCYBGT4WXVtnn1crI2ekZNViPSuySy3R5j12SFId2eUWDF1GOFVleVcoChsqcbB7Dx
AaxAVgKOGijJpuohSKdpheksibY7yl0UCjDqaIeSBCCZy8ZRZUIO54a+BMDfxKMe7jKXiGbQJCdl
pesHZq2nOe+1K7EcSlhc9mAfQqhtVEYR/SK05vYnza8ZNAizzKvZvAwdCWa3fMjep7rSWUiAcyKU
X7CfmvjhkiRp36csGnI6MYJe5ESWKt8iiLPO+cUv41XfTrMNn/6ZLqjb+WFHKSjhL7xYuTYlOgQr
/E/mwK+BnNzMEsnQcjKFZqndolEy6OvdBufyQbFR+ZDMNWfSw39u5vU3MIKu4ZUIwJVsPqbHoFmC
pYFIoxm5JE4YKFjExZb8kP+EtFTyYOMkEyNSbvYWs9etNBZZd29TPW6FQNJnS4BrKXjlA9Anh4R7
wuBU/2zIGpJWuWlhHULDBRy/HDMr4jnNhCnf9CTyRTtzZHEoSpCsAeV0I3ughWLfNQjSDgQ5tt8l
lulyduGRt50sZ8gd3AApuDVMrhiKyCRLH7HeEnD9yWSG0yhjZTujg6JuqSy4emL90aRDwOaZpHH8
E9P9jbUkA2zzNFGVykW9loA8lg5zlRp/xl72MNTH3QBpZxZip9bQRmzMDsg0LRlNHS4VZJTPYiQV
GpKwPf3HVE3aiEivKs9Fkz8zaWXT+16UwD7viDFjSWOpvdtA/O43Y3GhmDFKUXJqNRFkVQzbwECo
jXwTyWbgigtrQdiYLVpTD2HyllO0U1rrwA5+M1GKGst3TKCTw4eMq4ylUixFIOnx4uT1mKD9RUwo
PrshIHk5/yWcj0RY4xdJXtvTk4flHb65ubAwF5eSspT5GfS+2yCyWUi4+45ZreWMR9s3QwaCACTz
T6Jtq0ijLYMUc5K66EKSO1CLFaZIAfe90BTpcCqfwaQoAsPrdg6Bl4Lsjzxf8zazWilWZF3J6x/5
BGe+V5EpjjUaNbEM3CyAXXnUMOV2swnO4WbfhFwaJUfL7B0amSTUhs3+bcELYmTVfV8Eg9wqAD9M
mnPPPGb3KnWkJoxINJufPUSi03iQ42criwkJKP9KhRequFU742xthXotOe3Dk1Fc4XOSbWflOL5M
bUXu5qSNI3JtbuoImkP5DhLm/GTyIEgSyQ8ZznQ5YR13UrVthNiv1At8lTka+HvNeQstOGSoe/Fs
O6Fj/msIqrJLcc4jw8bWwAdgnh4yrNUXPkl9sgyX2WS6sLCVzk2PEbAP9wphldQFMXcMH9uc29Ky
bTHdySCAPR8CWSHnc6viQW2Xx273fuxyHW+oqVrVbprjOeJ5JKgP4ZMPCi3CA8vWyZo3Ug/lYPP7
R+H9B3Q5APwn1woIt+MGd0QU8ZXbjDMwIux7BBvHAOcdjnsXdW4U5T/cgz3yDuVIBzPCBH7yWARb
9ENGsfxBc0+3PpXoBLPHjRl3QPQz1hyXVj+H8QuecU4nLb+zEQ4ou96Ubq4M6bRVjTjOGH6Y5f9F
YOdSEiovlqj+WAGGw5j4YdWi+q0Cdq8Deakw7cXTACcOenNxfIvZSNvV1RVLw756bff0BrlkAwu1
ouRLt08l+0t/IcEonHAVsFsc8cCPphmXZY/hLHn70Z08mbksThpnwX8CeJX2foXL5AYaMGpMdHiP
0JSa79XKVF+c0QUig8tu7rOIkMFQrC/lHP2x5xjiU2hywNQIoaoQ8eh37UMFiaiF3BFx90CRQiOn
1q9bif9wdpF+lH0c2XpmQliWeIWCvdpPGZyBavCUSJPfsiqVtc7JvzoNdbaBLgiOt5dsTrm7+cBT
KR+MjtzVqYft8wni1VHFRhgnNHxheuCLpojAnkY+q0pgk24t8pFFIN4K4HraEpxDLalphHyfVOdR
0FTt33fgVeAFIAwEhdCIm8kbaFd9DowFgMj2KM2QGG5LNo3/V4vupVDSqWI/B1EATaZlpc9hVXck
L6BvwLx3UfGl98fSSsvvt5AG7MjgSpJ+icBK4KQoJ0aDO64WL9QVySNdf4DNBRmElKUmjW8A11sE
FGKqC1G3/TeCCYJ0fQP0HU6ekQUsTW67INP0AzQ0YSb9Zkl2GlRxtA4dNn+DiJSzhpLbrryLNIhA
G6Ep581CYo87RPyn8upui8KE9NCz1aJSZSur1VJ4QgDIoYpDLs2so7lAg0uMGU6d+YpGGKvyiXP2
5wlCw2nsf/rHqJn0OTgZftNKdm1x8s99vYWm4aOpya08e9+D0gSD1bvMcD52omBUkn7Rzdzv4RaY
kocX5lNeq3zt3bIvym9biMQE/0DUdnavE0ZhVXxlhlPL4y1z04J0dmL9/UCe4VQMMq3TgQybcj+C
3tczP70a/nE3y1Ia236kUBJbCFR9vW++SDiTn52lPqyYy6qaXF2lW4St2hK3vVrp8QSMDqyFfi2M
4hTiybCnxRJqcAUgyuH3CZFxeRiBv8kwn3NuqUxo2trDOiw/f6Uoh3GlVCEuVFGEi6lQeCNSJ91c
OuSvwp+KUow30AOcrlDj/PSK+CHtd/biea+cS/L3qBXnWd6P2M5eu/LJVh0U6rAjZBOXYDbmRi+3
cWzXJ3NKfsMeRyFLGuagXrgP62K63gFwF2q9EwzA+QqdXVqc6koPErE9OiRLFCsqDAQn5gFaLK/R
JWSJTWQCYC4ISbiL/045to8jOjw4CRYJ+I1Vd/FeMiW1MVU+5f7qfTvNdrRTXz0jZRJpI8eVGP7n
/LhSYPoEGg+0sJRyKigUjKEsiCL2JqV8wxjnhDFy7rUBE2qqw6yvl6hBq6To4uGAykWV79K/ep8O
/OSN0W826wxQ4Sw5ORrKZFqINtgpKpzwATnHc6KqikgrW274wbPDybXGlJabYbE/PyyHxT2bE0Aa
aGnrAoo8T2nCJcwZiNbQDw/jgfac08OmiXFky/k6kvI2mK7pMHxnNVXffFS6FJi7zi55RF04hOju
UaZEpSNOe5ZEfn8BUtllmvSqGFSgIpea9l3qBSuuq+lWcZHw1q48Qse7eo8HOL9kEy3tGycADEbZ
0G78wTrrCV6q/mz7XqRq+i0TtSC0Ur78+ddJk5mfjL7Ti1UvK3jQSqL6LaeIR4mTH+eLfdm5EMyc
SpjlU8BeumPJSG3WevtAXi8hTJ6OZCiAbs5fOpkWPvrsBbneLzJwaXNxl3EmofFOmYZmI8/rpRR6
7G3v7adZ4JwGv3z4PbEgPSlSYF7H8KWzzeJjlmdIttePFLWUMzCiJhBbmAC5Y4iCH48DWtIq5bAt
rswSXtr2u16tPa8JiVvgY5UotipO0nyikyspE0wGSAkVOpT5voksF48cHJi+XsOTClLM57AEAtNR
BZ70mL72JHOdNp5tPEwrHoIrAy3ko7tqXNQ0sXmqCKXQteVJ6mnG8ERWnSoFGFZbr1WqCcbE33bA
N6WDL0RKtn/w5ignhh6swhQ3jmUou+/iF3OiNiJEH/9WCP8aKlHZfcOOdha0M8vLOpqzn529hqDI
XejTZKBwGKL9wlZHhjiU5OXy7qy/LcpoKGP8TnKN8tKe/OJI7EGQHxcT0V3RdsrotsCdHmJ57Qxw
MfaDiXEatBjvRfAnUp2pcN7HhShtoDIwFnnN0d0GUDGkQz29NjhEIhaJ1i/Nt6bvmYzdBW7TjL+H
7lt2uv6SJv9vOg24poYIiumj12HnGNG9EYoljEpiJ01Nj/loUeAY+bVfYzIOV3qU1DuNNszgRCpE
MY5eXo9dNHdzg8tdwe8G5JWevo0HpOGOQJtzFcVpulXViyMDiN5u1akLAQ1EwHMR0Y733Lm7fzd2
Sz8mKr5OBzRWnt9XW+4RUk7gf2MROK8tjVUUHCTUM2LVk0G5GFDUATSHp5wsd8Z+vs2+TdicnOn7
/VI2/XsayPoEHVlvGdtAdAaZc8Gx4P+aJg451e/TrwE+bShoW/BDBudPX1SG43kNIz+uBjU2v1HN
sAuKMGe1O1c5L2nJaV5d44cQLTpc+2jAyPC4/eRI9FtCTZm1SyOoo5DBHG0bkrhY6aiRg4Vp+4mQ
qMe1WDLlc09kkiycDIzMBdyn+TbJfDXsYQtNxqDx7GMyBU5+7BUohCJtEW6lw/zt1r+r+QSec1bL
820Vd60N4Uv/VvvOZNtQUKMHxxrU9mOKXDvdBzdpY06Lv1zHZmcx6AhGrsz3SH7ystJr3J8v2XpV
ZqcyMZpSd8S5eUAltlN7D3xbpr97cZ9qRS3sGmG9N4zigeseL0jcZAv9N0k7GeaqweL+ZioxLYXL
b46RX62hBKE9ZragEekg7VI1viuZJ56eU0R6pz+DZ6+Bj8G2avnSFrG87ZoLNZFEqKy6IfH3s/9I
NA7hu8HOYEESJD5bs86Ys6WfHZPHtEUA0KYi7TKYX3HYObf0NBW4GXmL7coYnaHWQBGOBVdT0ue3
4MrC+iknko39Dc4bDPWPyYyn+YM2Rp3Cp+AbF52GWQ0ghTRWp0J3R9Ybxga1qkwTiv81w+ZEi49P
jYFmlcqGDzoKPRQa0ZxvKuZeQvutDInI6WajLCtP6RN1j95xkkWpmymk13BBieOgaIvAsecmUDIa
fjWcrSvxGnNqa4nYlG0rjHN8zSl8ha/Em7TmQkGViWu9e/ljdPUId9yiKaWXn34f2ftBunssT4dg
3uhitejackDIKdZjg1uy1Wnz4D4eU3FQrpVSblw1kS2G+5nw3MDUQsSQdv9emAxjWgzTrzIbI0b8
Ttugqi7cqNA/Z6XPAAIoeMz6K8Z+DW88U3DI94FtUXIVbkPQ1m32rO17myoIAKPoM//+rcD8QZos
eJaVYifuoAo+1Xnt3BqzRmgx4FoqACIJcG/Xq8Scm6nnE9wHUmA2jduC5zdgMoMsi5cUIhNE8Kjs
L6H1lLAEEFqRp7ByEBiksXQTFkwD+bR1w8kxFmQtirA7lsXV3JdFhnjg2Y0qICFo/QIje5ucn/Xt
rJeDxL/zS59lWmux9IJJVQiJjtAY6HByzgCT8BIyTDgukur9JvT9q4Kbiqpdlhzj7hbLebJgNhfS
feAWhNEWQ+qWnGHR4ZNBGLYWl1TUCUa9X7knGowN3T3U/emCuvYb7PMAYv97K2d0cBi2gfKiHbZS
eG6650IH62KNJDr4HPznPOLtmvHXKHygPRJkH9RoNjKKVdFZakTD8bE25vOX7tiGMtPOAin5R01N
zHrOB/l0swPT3rZTE1E75AQBInVj7pWS6H7gIe8l9Phn56N2pnRamhG/GMJciAkzZWC2zAsnXo5c
R6dFIur+vUODKON1yMtISD8HV9tJdKQolJ5LyGUmky1saht/QqkNY+WXuhu7Nu/Sl0MP7RoYedS6
dcC6ejzPv5AR3n029l01Qe30fVnUNZX3czIWVsx0Gb2wow0M5LAC34AHcO9XCTGomtSVKpmbC2b+
8ATm9YMMBAiqX7+BEgLime1Hb7xubPqb0m8n/a+bCj67fWR1BOEY/geLunwDtiB+wLoqO4MnLXXT
f/Pt+UcH888jyWnxENvYttUgPRD7+wpe2GIUHLH+Zixob9uPsNnV1SvPyxa5vWZhv49Twm29T/gr
uqwa57mGh32Sh/Ynsguuxpgv70uv3+2xKLRWFq3qZgTPhwssuSjFDYeynUtP1g+MIzajJ5qc9GT7
Wk/sXRoKEM8afQyOhHIJqVNbM8vgRiIW14TkoLk9adX0HXpn1gYfaLcWz253oNBhc6t5j2/cUODA
Rr0CfAau39YAQbissYPPG7ee+EUomIT2ddUog9UATCc5XQ/pTMgBdDTQNN2ETXaZ2/xzLADXvyOb
Alom89ce79IyGD+ZyfY8V09Y1d5+BunL8YhXdaJQ/Qb6Z9sw7yUQK23MuEpw+k1qdAlBCfMoo5OX
UHb3a2Yuc5Gla1rKfx0M3SekX8akJHoNLnF0UC54VsiVIum4vbtK5QaTzcAts+OOSzn2VRbBD57L
Gc+f+NlbDQSlf+I61oDKzNm9XARdOLiY55ua5bz3qgG60PWEpDKZDIUGJXkfPSllebIObE+A0hFZ
grTOxlNN0RDnGRkY7EAItHAO0Wb104LiYBjewP+DVRdFsdWTbW/fJnI5dA1VHgSiFDe44Pu0Pf3t
bmKrQkinvHN5TDzNzRFdmu3c+Lh7GTPwdpFgn5iNYGAnDRlztnRbhMGU0hFYXWlx+U76V9/DeBXJ
3hpBZK+OVL4ONR3rxPAL3qRJ3wuUVtJ+GOMPZ7ad8qTMOMDmel9+jNG/YYWg6V5aMLRMZ+IMBspt
ExPfNM3gPuDN9k5lMdnPtrxXt4a+Mvzj7iavlSt1jnqzwpuR7/Dqmw/fuEFKnVH/P7hpDwjOstdg
HpzCD+Y/pGA14oVGnC66mdIdYR+i3rue03mlqvTcHkJ3VeFlWAE3ybKrsS4/4Ru1ol/GfNpO4Eub
cSTq3wodRyC9EIGV61CjgwUDDMadRgp4RIq6rjgbkS7MufM20nfuOPCVq85Yf+1XknJ8bg8bC6Qw
jDS0RV7LpP/1GO8Yqb7avsZ2kDD+g2tNPBm2l4sNj2q4mK87T4d9lELdd+qDT5Ykc9fqE+pfkTmx
ULGsHtEBNO0Xg8Q0rrsxmEmkdW68vT2i/O64MTP2UCGTiVfjFll0ZCIJj28Tcfxw/9PJNHOLfSgp
Xx/b7imlrPQAfTNGCZhvnTcUKzWT2G+15Ku86X3KfMGbQ+IKWY1nOEb3XzAxEYpb1Jwqc4Ay+Ii/
AwVMCq7KwTqSlLtEGXE1fjsTNG0TaoGxT/iSBkci+uD73pVoPLCEH3kTiLAyfBLMezW20SKtFLP+
THJZN7ZjR2Tx3bLikWtYKPUqMoofSQDy/TACgIKAvi3WHw6f7SBtxpkdNtxwJCF/5tTLik36Zfj5
qYVbESqHxhf2+tPpH8oNAY3FjQvzGKGHdvV0440as35Hi8Tr/tLRfo1uh4AIBFlPLKqG0fPBrcX2
Cl3tBzC2KP4PMy6GJe/COdp2aL0t8IOd5FPA5SFM/lXnYOcgXWeeM23yDLrp5r1IYRfFMvTp2jyz
CZnhKZEErBwsa3IW8NmK5vD2MOyfRfu8ONvz/SAyGEi+HBHqIKXtX558k9Sq3k+UucW/qhQE70g8
GcXL601jl7gJyaiqZ0kV4LXU8jYGqSvQp6RSiHaUlmo4nPkQrtg4AOJrhcr6irf8AZz5qU8U4MT+
8T/hLQbMIaukQ7hMgr6rZi98ykQWx+dBwaDgWr/r8vKOkQjWX9Jk3dHbnn7DSAMa0Q==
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
