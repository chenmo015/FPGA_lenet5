// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Mar 10 11:09:12 2025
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
