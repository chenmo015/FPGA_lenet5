// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Mar 10 17:20:43 2025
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
