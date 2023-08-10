// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Tue Aug  8 10:08:07 2023
// Host        : hacchead running 64-bit Ubuntu 20.04.5 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ xbip_multadd_0_sim_netlist.v
// Design      : xbip_multadd_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcu55n-fsvh2892-2L-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "xbip_multadd_0,xbip_multadd_v3_0_17,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "xbip_multadd_v3_0_17,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (CLK,
    CE,
    SCLR,
    A,
    B,
    C,
    SUBTRACT,
    P,
    PCOUT);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF pcout_intf:p_intf:subtract_intf:pcin_intf:c_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [23:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [23:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 c_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME c_intf, LAYERED_METADATA undef" *) input [23:0]C;
  (* x_interface_info = "xilinx.com:signal:data:1.0 subtract_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME subtract_intf, LAYERED_METADATA undef" *) input SUBTRACT;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [47:0]P;
  (* x_interface_info = "xilinx.com:signal:data:1.0 pcout_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME pcout_intf, LAYERED_METADATA undef" *) output [47:0]PCOUT;

  wire \<const0> ;
  wire [23:0]A;
  wire [23:0]B;
  wire [23:0]C;
  wire CE;
  wire CLK;
  wire [47:0]P;
  wire SCLR;
  wire SUBTRACT;
  wire [47:0]NLW_U0_PCOUT_UNCONNECTED;

  assign PCOUT[47] = \<const0> ;
  assign PCOUT[46] = \<const0> ;
  assign PCOUT[45] = \<const0> ;
  assign PCOUT[44] = \<const0> ;
  assign PCOUT[43] = \<const0> ;
  assign PCOUT[42] = \<const0> ;
  assign PCOUT[41] = \<const0> ;
  assign PCOUT[40] = \<const0> ;
  assign PCOUT[39] = \<const0> ;
  assign PCOUT[38] = \<const0> ;
  assign PCOUT[37] = \<const0> ;
  assign PCOUT[36] = \<const0> ;
  assign PCOUT[35] = \<const0> ;
  assign PCOUT[34] = \<const0> ;
  assign PCOUT[33] = \<const0> ;
  assign PCOUT[32] = \<const0> ;
  assign PCOUT[31] = \<const0> ;
  assign PCOUT[30] = \<const0> ;
  assign PCOUT[29] = \<const0> ;
  assign PCOUT[28] = \<const0> ;
  assign PCOUT[27] = \<const0> ;
  assign PCOUT[26] = \<const0> ;
  assign PCOUT[25] = \<const0> ;
  assign PCOUT[24] = \<const0> ;
  assign PCOUT[23] = \<const0> ;
  assign PCOUT[22] = \<const0> ;
  assign PCOUT[21] = \<const0> ;
  assign PCOUT[20] = \<const0> ;
  assign PCOUT[19] = \<const0> ;
  assign PCOUT[18] = \<const0> ;
  assign PCOUT[17] = \<const0> ;
  assign PCOUT[16] = \<const0> ;
  assign PCOUT[15] = \<const0> ;
  assign PCOUT[14] = \<const0> ;
  assign PCOUT[13] = \<const0> ;
  assign PCOUT[12] = \<const0> ;
  assign PCOUT[11] = \<const0> ;
  assign PCOUT[10] = \<const0> ;
  assign PCOUT[9] = \<const0> ;
  assign PCOUT[8] = \<const0> ;
  assign PCOUT[7] = \<const0> ;
  assign PCOUT[6] = \<const0> ;
  assign PCOUT[5] = \<const0> ;
  assign PCOUT[4] = \<const0> ;
  assign PCOUT[3] = \<const0> ;
  assign PCOUT[2] = \<const0> ;
  assign PCOUT[1] = \<const0> ;
  assign PCOUT[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_AB_LATENCY = "-1" *) 
  (* C_A_TYPE = "1" *) 
  (* C_A_WIDTH = "24" *) 
  (* C_B_TYPE = "1" *) 
  (* C_B_WIDTH = "24" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_C_LATENCY = "-1" *) 
  (* C_C_TYPE = "1" *) 
  (* C_C_WIDTH = "24" *) 
  (* C_OUT_HIGH = "47" *) 
  (* C_OUT_LOW = "0" *) 
  (* C_TEST_CORE = "0" *) 
  (* C_USE_PCIN = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "virtexuplusHBM" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xbip_multadd_v3_0_17 U0
       (.A(A),
        .B(B),
        .C(C),
        .CE(CE),
        .CLK(CLK),
        .P(P),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_U0_PCOUT_UNCONNECTED[47:0]),
        .SCLR(SCLR),
        .SUBTRACT(SUBTRACT));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
C/5Mh/YfQK+xvzcE2CGtETuPBeLiyJko5tNa9mMrxf8GTM/0mqqMZ+vYDutRWwlkGLoBJ0ubJ2JM
hSYnF9uwe22zt9N5LFdSRZxMoN1o6c2PdIJyFX9QiG+G0k5olg9eEzsigfNpc9kE5brQ+zVlZ0BV
klXrD05hnhWq+ZJys/w=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
nhu9PWmxjSOqIMDTXJV+4qo0FPiBJCygcWuN/bfQzqY2oUKKM8378Fb2UT55vg8n4G10m17vIBgN
+Wy6buZC7GhxULhm+9qKdG61k/7yfhvEyQUBzudlOBUaIUk7ZAeE6SGH26C8h1WgBFSBJBshielG
kmSnefelvtJmMqQynpqanYQE+2/nM45zHVEXMtgEl8NM+ittmjnbmsjMG+VmkcpjTiitr8v+SSgM
RUwmbOuITmj1SaUWkm+IJTDW4bnipSqF0iXScNDVurlEpJm4oLvKdM1ottYIIcXR6+Fa5dGLRubI
LjYe8sQ49kCgXyYdFk4JbJANd3OdYx/U0839pw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
oLOGB6O+5m7WVYa3aB6L+szJIkfErI3K6c0Z4Xd6Cc9YLnPbUoTR/E3N7bfACANo1RtCR1KrgOT9
QRzSpMaWuUNpHkoBWkpOvvqpujGg7n+KNjtsXpeAJDMZq0hpkCFMyTIbglQJfVL4ds7LBIztVpT+
XPSPp0rHN6MvUs/o0sQ=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
b3H7uIeGCIVDgn3FEC671rtMncRXCjR9RBfw6OuWzlyF5wFk4ElX2tB2gwrWUb2Com7mmOGUcT8m
dWBnb4fgFyaI4CcP0cDJZ1RBfKHzHsnVnUtydmh17jwFjOhuG4oqUfxDBVOziYixuf8xqsPD1kIx
AAGgp8eCh/3TTWsXe8MqUHFhWLAFBHiM+g9tiFtJxHBAyX5v+8avU7rSRQOteILiCl/aE/ZTg1U1
TZRYZm9xCtpTek8kcIXycf8cf1vmkeYfjYqsPcKnLXjswHKcSvCTgJBvdf6/NU1hADbYz5krZkN6
cP43YF8Es6pXZ5MZxRyvAulHMEmC1vBKEV4L2Q==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
hNojWTRiv5xJXFjSuajQtOI6VJWjSVIasMceSy/iOADWwlykMyPQqJwBZv9vgyG2lsbPzupIZZOt
sY4+VQKC49eSzzBiqlXJuuRgTh4eG5Sj78MJPFi8Z4JHdANbBDjcsfEyFcFinPG8C+6ObqSWv3sT
fh66lPvK05YKvRong1DaI4yDI+LeF0XCXF9jXawejRWPqZyQQRofEUn3P6/HL3rOQ9WrwtOgLOh4
eld6oolD6hKjdN6z7BtfypoG1+c9GyXB8peQYSYy2mC/UhPM2He7IScIeEh8FKNZOETke8ShtPdd
8KijcT3YF0mZbR+JEAYmPRwljDtmkR1nmLPJ5g==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
vNoNhNOiLgedrjzCipcIWa66MfCSJrQLJjludHrumavTx1oA+4ROcs5sx9EIY16AxVabVb6PSj/B
6g7QMmhWOHO5XWCGsLGngpWlMaz7FPJIrMDMH0FqHULVZgn+ytshKF3OiHU9DKUfGAkx2o6xKR8J
v2jv+NfcjYrjtp1y5L007VCIwcNtkKJJXaDQjJxbYYOB0uzxwQIXRo+SEib+esXDvZD6Ikc55nl4
wE0bh+voYoBpOgDoGMiOgpg8YJnYWFS+aCT4aHJqb0+12fK4HJHyN34p2V9mna/PBHxQttZEjbwL
t5GBDgl9IiQOzvoyMMwa3D9yJPGWNEJTOJaUbw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
UWO1yL0EL8CXhMsuZN3v7pq9vqI3Hx8I4AdpxQRWS35PlhqAcAjYeBVG9msiPa5PzWiULLQfpvtc
jErP46XJGtGsEiYBMIv0Sy4sw0m1buhgPQC3ebkJgAk3bspWMUEsvYaN1IfFXabxN+RYANz3tJ2Y
oHgpnvvpm8OrlQUsgkwwn7FgVUGvBHoaj3vopWTMROl61+OL1aj+VLKQvwlZuA30e5yG7JAT159Y
e+xbMUxDz+W4RK0kPzZxnlU6X2HGieEEqGVzuAHvbaqUsRHZF294LqHX4u2WuTM74rvH69Kh5wL6
jYEYgCU9ma4gBAA98slrAnjNqn4bY2f9DG+now==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
iXm1XonW4ervg3D4DUJphNzJ6vN12GMfC70OgzuNrZ2kX9fFpWbL5IBPnCTMNnNWQy0GGe6hvPmb
j7EpeR3MIhJR5BcSdHMR4BVvSo0AEM+UmieNsuTc7dTw++8EucnKuLvloLldJo1b29DO+LZfqkGP
M9z2zkXfSVOqQRNGzxLR5gGJLHNfjxGz8MOIJ3HaDDAbO1eEgkWN9ZeesYwJrgERNSubcEhjLzl8
dVi5A1iTEa6WcsQ7XpUZkZTrHlM+/ZUnuZelrt2eHwx7m5XAZzHXbVz6YPrxLVx80IcJzqkykiEp
dMotGjzHWB0+tNy/gRFTUB5rpFt3LtF2+O9mZEf4nNluB9zmYqmvU9T4zeiID3NuEe4WOZjruJ0Q
gBPt5imaHECnAFxZ7QWVRp1rGkX8eS8I5qjfVJm8+pKqvjc1MGkAv2Vh4RG+n36yShUI44QIDYIY
zqj5fbexc27+CEmjJEFy/Cwik0yDg15IXyQYIkVLbBBdXfuQsGR6lI0A

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
e2TCE/IVroj0BoMutEWWgUoHdqmqHN4Vq1aGvl8tHLqPMgKPyusaF/EU/+MvsIWjDyZip1MmWOcx
jQu5Oy8IWt51LTRIQJ0x+kU2WDMNmZRHSdVAR8ORyzaV+63xJ+1FR21OuVBTsdN0zc5+xPOZn251
Ih7Dkw8u+guep7Yr4t3jgw+4crsiBVVM+5WJvUb5HgZZLCirWswHL2EOSwrlxmh1UfYzXoib6RPE
Ra/hqZSom0279kPBw6Fx+riPQZSw7jyFJal9sJMpp1RQHG0wo0DgA0V8Ot4NHxUc9Fwq4+hnCyfi
r2lvbn1yjpQbLFKBIZrlQAud1cQVbPc9abtdFA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Asb71sfWWEB511hqxa0PSGGHLoPaA8h9sHPHXN1/xbahIVG1PzLiFHvkjmk4tMBo58pgXBJyMXtP
dek/LDCJqteWBxro+ZqPD7goHX4Kyo3fw+ealv6biqyD5E1plfanHve/nwtVydYUWTXEgJiOi5aw
nYl6aWa6SFkIDN3eGyjAw3yIcFaL7/jUhIDEtFbcfejigvmWMb72yAmtc/n2Vj+0CyPYb3J5DEh2
iC78PlfuMR0SnIx10WzKIQsqlh6zqqekNyza6VqrDPx3nF6HzY3GL12uAX+IJH2pCBH1LbjMply2
NSkwZ+Ul7gGRj+/V1sCJT9EII1WWLbwtUmH6+A==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
kcMHX9SFuNS6M6dP3yXpk/aK3nAoXlNmZHOD0Y6NSHYKLK9oxgrpReRFTpy+Ux9RApLUH1KWpabF
THL6ZZ2IjjueQ4dqZjwq4GrBFz38OGSlwsAK0It60ofAF87XRlFxiHc31xkK9TicIUPwqrrFo4lg
jlBKF/RiQqkFiJLdLIcIfuEl0yAC68ITQw7za4QUl2p5RBZ9uh2XRp4n/JmxTgwbN6qQ0EbVSMVQ
tO6/OALHgqILM0JEvX0h4GcwXwb8Hupols9yqeojlMPFgBNbyjxuHNkHZTQYb2bbP6bFHElnuWDK
cqKx44nD8jxHLA+MPohMwb59S4EbKdsi9oRsXw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 30144)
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
