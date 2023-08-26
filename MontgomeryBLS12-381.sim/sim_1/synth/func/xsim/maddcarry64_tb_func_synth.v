// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Thu Aug 24 10:11:39 2023
// Host        : elrond running 64-bit Ubuntu 20.04.5 LTS
// Command     : write_verilog -mode funcsim -nolib -force -file
//               /home/rares/Vivado/montgomerybls12-381/MontgomeryBLS12-381.sim/sim_1/synth/func/xsim/maddcarry64_tb_func_synth.v
// Design      : maddcarry64
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcu55c-fsvh2892-2L-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module delay_line
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    DATA_IN);
  output [0:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [0:0]DATA_IN;

  wire [0:0]DATA_IN;
  wire [0:0]DATA_OUT;
  wire SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE),
        .Q(DATA_OUT),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDone/genblk2 " *) 
  (* srl_name = "\delayDone/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN),
        .Q(SLR_WIRE));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized0
   (DATA_OUT,
    ce_IBUF,
    C,
    clk_IBUF_BUFG);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input [16:0]C;
  input clk_IBUF_BUFG;

  wire [16:0]C;
  wire [16:0]DATA_OUT;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(C[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized0_7
   (P,
    ce_IBUF,
    DATA_IN,
    clk_IBUF_BUFG);
  output [16:0]P;
  input ce_IBUF;
  input [16:0]DATA_IN;
  input clk_IBUF_BUFG;

  wire [16:0]DATA_IN;
  wire [16:0]P;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[0]),
        .Q(P[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[10]),
        .Q(P[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[11]),
        .Q(P[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[12]),
        .Q(P[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[13]),
        .Q(P[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[14]),
        .Q(P[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[15]),
        .Q(P[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[16]),
        .Q(P[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[1]),
        .Q(P[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[2]),
        .Q(P[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[3]),
        .Q(P[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[4]),
        .Q(P[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[5]),
        .Q(P[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[6]),
        .Q(P[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[7]),
        .Q(P[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[8]),
        .Q(P[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[9]),
        .Q(P[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized1
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    C);
  output [46:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [46:0]C;

  wire [46:0]C;
  wire [46:0]DATA_OUT;
  wire [46:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[17].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[17]),
        .Q(DATA_OUT[17]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[18].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[18]),
        .Q(DATA_OUT[18]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[19].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[19]),
        .Q(DATA_OUT[19]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[20].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[20]),
        .Q(DATA_OUT[20]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[21].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[21]),
        .Q(DATA_OUT[21]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[22].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[22]),
        .Q(DATA_OUT[22]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[23].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[23]),
        .Q(DATA_OUT[23]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[24].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[24]),
        .Q(DATA_OUT[24]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[25].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[25]),
        .Q(DATA_OUT[25]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[26].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[26]),
        .Q(DATA_OUT[26]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[27].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[27]),
        .Q(DATA_OUT[27]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[28].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[28]),
        .Q(DATA_OUT[28]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[29].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[29]),
        .Q(DATA_OUT[29]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[30].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[30]),
        .Q(DATA_OUT[30]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[31].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[31]),
        .Q(DATA_OUT[31]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[32].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[32]),
        .Q(DATA_OUT[32]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[33].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[33]),
        .Q(DATA_OUT[33]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[34].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[34]),
        .Q(DATA_OUT[34]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[35].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[35]),
        .Q(DATA_OUT[35]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[36].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[36]),
        .Q(DATA_OUT[36]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[37].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[37]),
        .Q(DATA_OUT[37]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[38].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[38]),
        .Q(DATA_OUT[38]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[39].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[39]),
        .Q(DATA_OUT[39]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[40].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[40]),
        .Q(DATA_OUT[40]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[41].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[41]),
        .Q(DATA_OUT[41]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[42].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[42]),
        .Q(DATA_OUT[42]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[43].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[43]),
        .Q(DATA_OUT[43]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[44].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[44]),
        .Q(DATA_OUT[44]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[45].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[45]),
        .Q(DATA_OUT[45]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[46].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[46]),
        .Q(DATA_OUT[46]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[17].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[17].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[17]),
        .Q(SLR_WIRE[17]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[18].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[18].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[18]),
        .Q(SLR_WIRE[18]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[19].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[19].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[19]),
        .Q(SLR_WIRE[19]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[20].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[20].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[20]),
        .Q(SLR_WIRE[20]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[21].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[21].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[21]),
        .Q(SLR_WIRE[21]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[22].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[22].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[22]),
        .Q(SLR_WIRE[22]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[23].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[23].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[23]),
        .Q(SLR_WIRE[23]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[24].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[24].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[24]),
        .Q(SLR_WIRE[24]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[25].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[25].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[25]),
        .Q(SLR_WIRE[25]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[26].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[26].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[26]),
        .Q(SLR_WIRE[26]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[27].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[27].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[27]),
        .Q(SLR_WIRE[27]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[28].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[28].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[28]),
        .Q(SLR_WIRE[28]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[29].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[29].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[29]),
        .Q(SLR_WIRE[29]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[30].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[30].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[30]),
        .Q(SLR_WIRE[30]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[31].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[31].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[31]),
        .Q(SLR_WIRE[31]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[32].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[32].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[32]),
        .Q(SLR_WIRE[32]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[33].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[33].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[33]),
        .Q(SLR_WIRE[33]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[34].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[34].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[34]),
        .Q(SLR_WIRE[34]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[35].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[35].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[35]),
        .Q(SLR_WIRE[35]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[36].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[36].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[36]),
        .Q(SLR_WIRE[36]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[37].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[37].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[37]),
        .Q(SLR_WIRE[37]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[38].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[38].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[38]),
        .Q(SLR_WIRE[38]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[39].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[39].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[39]),
        .Q(SLR_WIRE[39]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[40].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[40].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[40]),
        .Q(SLR_WIRE[40]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[41].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[41].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[41]),
        .Q(SLR_WIRE[41]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[42].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[42].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[42]),
        .Q(SLR_WIRE[42]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[43].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[43].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[43]),
        .Q(SLR_WIRE[43]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[44].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[44].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[44]),
        .Q(SLR_WIRE[44]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[45].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[45].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[45]),
        .Q(SLR_WIRE[45]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[46].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[46].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[46]),
        .Q(SLR_WIRE[46]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayC2/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayC2/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(C[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized10
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]B;

  wire [16:0]B;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB10/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized11
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]B;

  wire [16:0]B;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB11/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB11/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized11_9
   (P,
    ce_IBUF,
    clk_IBUF_BUFG,
    DATA_IN);
  output [16:0]P;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]DATA_IN;

  wire [16:0]DATA_IN;
  wire [16:0]P;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(P[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(P[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(P[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(P[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(P[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(P[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(P[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(P[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(P[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(P[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(P[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(P[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(P[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(P[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(P[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(P[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(P[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP6/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized12
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]A;

  wire [16:0]A;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA12/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized12_0
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]B;

  wire [16:0]B;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB12/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB12/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized13
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]A;

  wire [16:0]A;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA13/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized14
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [12:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [12:0]B;

  wire [12:0]B;
  wire [12:0]DATA_OUT;
  wire [12:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB13/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized15
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]A;

  wire [16:0]A;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA14/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA14/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized15_8
   (P,
    ce_IBUF,
    clk_IBUF_BUFG,
    DATA_IN);
  output [16:0]P;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]DATA_IN;

  wire [16:0]DATA_IN;
  wire [16:0]P;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(P[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(P[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(P[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(P[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(P[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(P[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(P[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(P[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(P[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(P[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(P[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(P[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(P[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(P[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(P[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(P[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(P[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP3/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized16
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [12:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [12:0]A;

  wire [12:0]A;
  wire [12:0]DATA_OUT;
  wire [12:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA15/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized17
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]B;

  wire [16:0]B;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB15/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB15/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized18
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [12:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [12:0]B;

  wire [12:0]B;
  wire [12:0]DATA_OUT;
  wire [12:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB16/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB16/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized19
   (P,
    ce_IBUF,
    clk_IBUF_BUFG,
    DATA_IN);
  output [16:0]P;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]DATA_IN;

  wire [16:0]DATA_IN;
  wire [16:0]P;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(P[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(P[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(P[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(P[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(P[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(P[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(P[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(P[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(P[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(P[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(P[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(P[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(P[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(P[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(P[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(P[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(P[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP10/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized2
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]A;

  wire [16:0]A;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA3/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized20
   (P,
    ce_IBUF,
    clk_IBUF_BUFG,
    DATA_IN);
  output [16:0]P;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]DATA_IN;

  wire [16:0]DATA_IN;
  wire [16:0]P;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(P[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(P[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(P[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(P[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(P[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(P[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(P[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(P[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(P[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(P[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(P[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(P[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(P[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(P[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(P[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(P[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(P[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP1/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP1/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b1),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized21
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    DATA_IN);
  output [47:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [47:0]DATA_IN;

  wire [47:0]DATA_IN;
  wire [47:0]DATA_OUT;
  wire [47:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[17].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[17]),
        .Q(DATA_OUT[17]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[18].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[18]),
        .Q(DATA_OUT[18]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[19].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[19]),
        .Q(DATA_OUT[19]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[20].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[20]),
        .Q(DATA_OUT[20]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[21].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[21]),
        .Q(DATA_OUT[21]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[22].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[22]),
        .Q(DATA_OUT[22]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[23].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[23]),
        .Q(DATA_OUT[23]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[24].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[24]),
        .Q(DATA_OUT[24]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[25].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[25]),
        .Q(DATA_OUT[25]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[26].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[26]),
        .Q(DATA_OUT[26]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[27].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[27]),
        .Q(DATA_OUT[27]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[28].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[28]),
        .Q(DATA_OUT[28]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[29].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[29]),
        .Q(DATA_OUT[29]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[30].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[30]),
        .Q(DATA_OUT[30]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[31].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[31]),
        .Q(DATA_OUT[31]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[32].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[32]),
        .Q(DATA_OUT[32]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[33].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[33]),
        .Q(DATA_OUT[33]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[34].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[34]),
        .Q(DATA_OUT[34]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[35].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[35]),
        .Q(DATA_OUT[35]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[36].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[36]),
        .Q(DATA_OUT[36]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[37].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[37]),
        .Q(DATA_OUT[37]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[38].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[38]),
        .Q(DATA_OUT[38]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[39].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[39]),
        .Q(DATA_OUT[39]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[40].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[40]),
        .Q(DATA_OUT[40]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[41].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[41]),
        .Q(DATA_OUT[41]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[42].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[42]),
        .Q(DATA_OUT[42]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[43].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[43]),
        .Q(DATA_OUT[43]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[44].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[44]),
        .Q(DATA_OUT[44]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[45].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[45]),
        .Q(DATA_OUT[45]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[46].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[46]),
        .Q(DATA_OUT[46]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[47].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[47]),
        .Q(DATA_OUT[47]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[17].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[17].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[17]),
        .Q(SLR_WIRE[17]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[18].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[18].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[18]),
        .Q(SLR_WIRE[18]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[19].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[19].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[19]),
        .Q(SLR_WIRE[19]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[20].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[20].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[20]),
        .Q(SLR_WIRE[20]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[21].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[21].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[21]),
        .Q(SLR_WIRE[21]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[22].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[22].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[22]),
        .Q(SLR_WIRE[22]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[23].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[23].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[23]),
        .Q(SLR_WIRE[23]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[24].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[24].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[24]),
        .Q(SLR_WIRE[24]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[25].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[25].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[25]),
        .Q(SLR_WIRE[25]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[26].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[26].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[26]),
        .Q(SLR_WIRE[26]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[27].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[27].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[27]),
        .Q(SLR_WIRE[27]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[28].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[28].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[28]),
        .Q(SLR_WIRE[28]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[29].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[29].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[29]),
        .Q(SLR_WIRE[29]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[30].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[30].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[30]),
        .Q(SLR_WIRE[30]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[31].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[31].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[31]),
        .Q(SLR_WIRE[31]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[32].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[32].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[32]),
        .Q(SLR_WIRE[32]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[33].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[33].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[33]),
        .Q(SLR_WIRE[33]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[34].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[34].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[34]),
        .Q(SLR_WIRE[34]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[35].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[35].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[35]),
        .Q(SLR_WIRE[35]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[36].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[36].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[36]),
        .Q(SLR_WIRE[36]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[37].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[37].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[37]),
        .Q(SLR_WIRE[37]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[38].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[38].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[38]),
        .Q(SLR_WIRE[38]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[39].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[39].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[39]),
        .Q(SLR_WIRE[39]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[40].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[40].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[40]),
        .Q(SLR_WIRE[40]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[41].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[41].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[41]),
        .Q(SLR_WIRE[41]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[42].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[42].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[42]),
        .Q(SLR_WIRE[42]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[43].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[43].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[43]),
        .Q(SLR_WIRE[43]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[44].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[44].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[44]),
        .Q(SLR_WIRE[44]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[45].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[45].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[45]),
        .Q(SLR_WIRE[45]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[46].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[46].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[46]),
        .Q(SLR_WIRE[46]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[47].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[47].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[47]),
        .Q(SLR_WIRE[47]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayPCARRY1/genblk2 " *) 
  (* srl_name = "\delayPCARRY1/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized22
   (DATA_OUT,
    ce_IBUF,
    DATA_IN,
    clk_IBUF_BUFG);
  output [15:0]DATA_OUT;
  input ce_IBUF;
  input [15:0]DATA_IN;
  input clk_IBUF_BUFG;

  wire [15:0]DATA_IN;
  wire [15:0]DATA_OUT;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(DATA_IN[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized23
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    Q);
  output [15:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [15:0]Q;

  wire [15:0]DATA_OUT;
  wire [15:0]Q;
  wire [15:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\delayDSP2_C/genblk2 " *) 
  (* srl_name = "\delayDSP2_C/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(Q[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized2_1
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]B;

  wire [16:0]B;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB3/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB3/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized3
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]A;

  wire [16:0]A;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA4/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA4/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized3_6
   (P,
    ce_IBUF,
    clk_IBUF_BUFG,
    DATA_IN);
  output [16:0]P;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]DATA_IN;

  wire [16:0]DATA_IN;
  wire [16:0]P;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(P[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(P[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(P[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(P[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(P[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(P[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(P[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(P[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(P[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(P[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(P[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(P[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(P[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(P[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(P[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(P[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(P[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayP13/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayP13/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(DATA_IN[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized4
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]A;

  wire [16:0]A;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA5/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized4_2
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]B;

  wire [16:0]B;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB5/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB5/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized5
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]A;

  wire [16:0]A;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA6/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized5_3
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]B;

  wire [16:0]B;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB6/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB6/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized6
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [12:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [12:0]B;

  wire [12:0]B;
  wire [12:0]DATA_OUT;
  wire [12:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB7/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB7/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized7
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]A;

  wire [16:0]A;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA8/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized7_4
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]B;

  wire [16:0]B;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB8/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB8/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized8
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]A;

  wire [16:0]A;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA9/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized8_5
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    B);
  output [16:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [16:0]B;

  wire [16:0]B;
  wire [16:0]DATA_OUT;
  wire [16:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[13].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[13]),
        .Q(DATA_OUT[13]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[14].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[14]),
        .Q(DATA_OUT[14]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[15].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[15]),
        .Q(DATA_OUT[15]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[16].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[16]),
        .Q(DATA_OUT[16]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[13].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[13].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[13]),
        .Q(SLR_WIRE[13]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[14].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[14].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[14]),
        .Q(SLR_WIRE[14]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[15].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[15].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[15]),
        .Q(SLR_WIRE[15]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[16].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[16].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[16]),
        .Q(SLR_WIRE[16]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayB9/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayB9/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(B[9]),
        .Q(SLR_WIRE[9]));
endmodule

(* ORIG_REF_NAME = "delay_line" *) 
module delay_line__parameterized9
   (DATA_OUT,
    ce_IBUF,
    clk_IBUF_BUFG,
    A);
  output [12:0]DATA_OUT;
  input ce_IBUF;
  input clk_IBUF_BUFG;
  input [12:0]A;

  wire [12:0]A;
  wire [12:0]DATA_OUT;
  wire [12:0]SLR_WIRE;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;

  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[0].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[0]),
        .Q(DATA_OUT[0]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[10].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[10]),
        .Q(DATA_OUT[10]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[11].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[11]),
        .Q(DATA_OUT[11]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[12].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[12]),
        .Q(DATA_OUT[12]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[1].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[1]),
        .Q(DATA_OUT[1]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[2].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[2]),
        .Q(DATA_OUT[2]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[3].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[3]),
        .Q(DATA_OUT[3]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[4].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[4]),
        .Q(DATA_OUT[4]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[5].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[5]),
        .Q(DATA_OUT[5]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[6].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[6]),
        .Q(DATA_OUT[6]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[7].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[7]),
        .Q(DATA_OUT[7]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[8].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[8]),
        .Q(DATA_OUT[8]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    \genblk1[9].FDRE_inst 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(SLR_WIRE[9]),
        .Q(DATA_OUT[9]),
        .R(1'b0));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[0].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[0].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[0]),
        .Q(SLR_WIRE[0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[10].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[10].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[10]),
        .Q(SLR_WIRE[10]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[11].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[11].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[11]),
        .Q(SLR_WIRE[11]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[12].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[12].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[12]),
        .Q(SLR_WIRE[12]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[1].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[1].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[1]),
        .Q(SLR_WIRE[1]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[2].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[2].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[2]),
        .Q(SLR_WIRE[2]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[3].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[3].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[3]),
        .Q(SLR_WIRE[3]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[4].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[4].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[4]),
        .Q(SLR_WIRE[4]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[5].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[5].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[5]),
        .Q(SLR_WIRE[5]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[6].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[6].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[6]),
        .Q(SLR_WIRE[6]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[7].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[7].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[7]),
        .Q(SLR_WIRE[7]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[8].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[8].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[8]),
        .Q(SLR_WIRE[8]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_bus_name = "\madd64_inst/delayA10/genblk2 " *) 
  (* srl_name = "\madd64_inst/delayA10/genblk2[9].SRL16E_inst " *) 
  SRL16E #(
    .INIT(16'h0000),
    .IS_CLK_INVERTED(1'b0)) 
    \genblk2[9].SRL16E_inst 
       (.A0(1'b1),
        .A1(1'b1),
        .A2(1'b1),
        .A3(1'b0),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(A[9]),
        .Q(SLR_WIRE[9]));
endmodule

module madd64
   (P,
    ce_IBUF,
    C,
    clk_IBUF_BUFG,
    A,
    B,
    sclr_IBUF);
  output [127:0]P;
  input ce_IBUF;
  input [63:0]C;
  input clk_IBUF_BUFG;
  input [63:0]A;
  input [63:0]B;
  input sclr_IBUF;

  wire [63:0]A;
  wire [12:0]A10;
  wire [16:0]A12;
  wire [16:0]A13;
  wire [16:0]A14;
  wire [12:0]A15;
  wire [16:0]A3;
  wire [16:0]A4;
  wire [16:0]A5;
  wire [16:0]A6;
  wire [16:0]A8;
  wire [16:0]A9;
  wire [29:0]ACOUT1;
  wire [29:0]ACOUT10;
  wire [29:0]ACOUT15;
  wire [29:0]ACOUT6;
  wire [63:0]B;
  wire [16:0]B10;
  wire [16:0]B11;
  wire [16:0]B12;
  wire [12:0]B13;
  wire [16:0]B15;
  wire [12:0]B16;
  wire [16:0]B3;
  wire [16:0]B5;
  wire [16:0]B6;
  wire [12:0]B7;
  wire [16:0]B8;
  wire [16:0]B9;
  wire [17:0]BCOUT13;
  wire [17:0]BCOUT3;
  wire [63:0]C;
  wire [16:0]C1;
  wire [46:0]C2;
  wire [127:0]P;
  wire [16:0]P1;
  wire [16:0]P10;
  wire [16:0]P13;
  wire [16:0]P15;
  wire [16:0]P3;
  wire [16:0]P6;
  wire [47:0]PCOUT1;
  wire [47:0]PCOUT10;
  wire [47:0]PCOUT11;
  wire [47:0]PCOUT12;
  wire [47:0]PCOUT13;
  wire [47:0]PCOUT14;
  wire [47:0]PCOUT15;
  wire [47:0]PCOUT2;
  wire [47:0]PCOUT2_add;
  wire [47:0]PCOUT3;
  wire [47:0]PCOUT4;
  wire [47:0]PCOUT5;
  wire [47:0]PCOUT6;
  wire [47:0]PCOUT7;
  wire [47:0]PCOUT8;
  wire [47:0]PCOUT9;
  wire ce_IBUF;
  wire clk_IBUF_BUFG;
  wire sclr_IBUF;
  wire NLW_DSP48E2_inst1_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst1_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst1_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst1_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst1_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst1_UNDERFLOW_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst1_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst1_CARRYOUT_UNCONNECTED;
  wire [47:17]NLW_DSP48E2_inst1_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst1_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst10_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst10_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst10_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst10_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst10_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst10_UNDERFLOW_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst10_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst10_CARRYOUT_UNCONNECTED;
  wire [47:17]NLW_DSP48E2_inst10_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst10_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst11_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst11_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst11_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst11_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst11_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst11_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst11_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst11_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst11_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst11_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst11_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst12_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst12_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst12_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst12_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst12_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst12_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst12_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst12_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst12_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst12_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst12_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst13_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst13_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst13_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst13_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst13_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst13_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst13_ACOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst13_CARRYOUT_UNCONNECTED;
  wire [47:17]NLW_DSP48E2_inst13_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst13_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst14_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst14_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst14_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst14_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst14_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst14_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst14_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst14_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst14_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst14_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst14_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst15_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst15_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst15_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst15_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst15_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst15_UNDERFLOW_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst15_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst15_CARRYOUT_UNCONNECTED;
  wire [47:17]NLW_DSP48E2_inst15_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst15_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst16_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst16_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst16_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst16_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst16_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst16_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst16_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst16_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst16_CARRYOUT_UNCONNECTED;
  wire [47:26]NLW_DSP48E2_inst16_P_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst16_PCOUT_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst16_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst2_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst2_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst2_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst2_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst2_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst2_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_add_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_add_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_add_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst2_add_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_add_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_add_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst2_add_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst2_add_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst2_add_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst2_add_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst2_add_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst3_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst3_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst3_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst3_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst3_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst3_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst3_ACOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst3_CARRYOUT_UNCONNECTED;
  wire [47:17]NLW_DSP48E2_inst3_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst3_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst4_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst4_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst4_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst4_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst4_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst4_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst4_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst4_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst4_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst4_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst4_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst5_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst5_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst5_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst5_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst5_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst5_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst5_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst5_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst5_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst5_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst5_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst6_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst6_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst6_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst6_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst6_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst6_UNDERFLOW_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst6_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst6_CARRYOUT_UNCONNECTED;
  wire [47:17]NLW_DSP48E2_inst6_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst6_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst7_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst7_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst7_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst7_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst7_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst7_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst7_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst7_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst7_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst7_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst7_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst8_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst8_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst8_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst8_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst8_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst8_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst8_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst8_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst8_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst8_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst8_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst9_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst9_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst9_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst9_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst9_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst9_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst9_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst9_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst9_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst9_P_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst9_XOROUT_UNCONNECTED;

  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst1
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A[16:0]}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(ACOUT1),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B[16:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst1_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,C1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst1_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst1_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(ce_IBUF),
        .CEC(ce_IBUF),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst1_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst1_OVERFLOW_UNCONNECTED),
        .P({NLW_DSP48E2_inst1_P_UNCONNECTED[47:17],P1}),
        .PATTERNBDETECT(NLW_DSP48E2_inst1_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst1_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(PCOUT1),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(sclr_IBUF),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst1_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst1_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(2),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst10
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A10}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(ACOUT10),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B10}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst10_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst10_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst10_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst10_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst10_OVERFLOW_UNCONNECTED),
        .P({NLW_DSP48E2_inst10_P_UNCONNECTED[47:17],P10}),
        .PATTERNBDETECT(NLW_DSP48E2_inst10_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst10_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT9),
        .PCOUT(PCOUT10),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst10_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst10_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("CASCADE"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst11
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN(ACOUT10),
        .ACOUT(NLW_DSP48E2_inst11_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B11}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst11_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst11_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst11_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst11_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst11_OVERFLOW_UNCONNECTED),
        .P(NLW_DSP48E2_inst11_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_DSP48E2_inst11_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst11_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT10),
        .PCOUT(PCOUT11),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst11_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst11_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst12
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A12}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst12_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B12}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst12_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst12_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst12_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst12_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst12_OVERFLOW_UNCONNECTED),
        .P(NLW_DSP48E2_inst12_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_DSP48E2_inst12_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst12_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT11),
        .PCOUT(PCOUT12),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst12_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst12_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(2),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst13
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A13}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst13_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,B13}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(BCOUT13),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst13_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst13_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst13_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst13_OVERFLOW_UNCONNECTED),
        .P({NLW_DSP48E2_inst13_P_UNCONNECTED[47:17],P13}),
        .PATTERNBDETECT(NLW_DSP48E2_inst13_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst13_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT12),
        .PCOUT(PCOUT13),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst13_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst13_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("CASCADE"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst14
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A14}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst14_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCIN(BCOUT13),
        .BCOUT(NLW_DSP48E2_inst14_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst14_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst14_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst14_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst14_OVERFLOW_UNCONNECTED),
        .P(NLW_DSP48E2_inst14_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_DSP48E2_inst14_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst14_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT13),
        .PCOUT(PCOUT14),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst14_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst14_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(2),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst15
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A15}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(ACOUT15),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B15}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst15_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst15_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst15_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst15_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst15_OVERFLOW_UNCONNECTED),
        .P({NLW_DSP48E2_inst15_P_UNCONNECTED[47:17],P15}),
        .PATTERNBDETECT(NLW_DSP48E2_inst15_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst15_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT14),
        .PCOUT(PCOUT15),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst15_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst15_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("CASCADE"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst16
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN(ACOUT15),
        .ACOUT(NLW_DSP48E2_inst16_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,B16}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst16_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst16_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst16_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst16_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst16_OVERFLOW_UNCONNECTED),
        .P({NLW_DSP48E2_inst16_P_UNCONNECTED[47:26],P[127:102]}),
        .PATTERNBDETECT(NLW_DSP48E2_inst16_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst16_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT15),
        .PCOUT(NLW_DSP48E2_inst16_PCOUT_UNCONNECTED[47:0]),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst16_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst16_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("CASCADE"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst2
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN(ACOUT1),
        .ACOUT(NLW_DSP48E2_inst2_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B[33:17]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst2_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst2_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst2_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(ce_IBUF),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst2_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst2_OVERFLOW_UNCONNECTED),
        .P(NLW_DSP48E2_inst2_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_DSP48E2_inst2_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst2_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT1),
        .PCOUT(PCOUT2),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(sclr_IBUF),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst2_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst2_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(0),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BMULTSEL("B"),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("NONE"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst2_add
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst2_add_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst2_add_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,C2}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst2_add_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst2_add_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(ce_IBUF),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst2_add_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0}),
        .OVERFLOW(NLW_DSP48E2_inst2_add_OVERFLOW_UNCONNECTED),
        .P(NLW_DSP48E2_inst2_add_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_DSP48E2_inst2_add_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst2_add_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT2),
        .PCOUT(PCOUT2_add),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(sclr_IBUF),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst2_add_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst2_add_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(2),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst3
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A3}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst3_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B3}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(BCOUT3),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst3_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst3_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst3_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst3_OVERFLOW_UNCONNECTED),
        .P({NLW_DSP48E2_inst3_P_UNCONNECTED[47:17],P3}),
        .PATTERNBDETECT(NLW_DSP48E2_inst3_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst3_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT2_add),
        .PCOUT(PCOUT3),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst3_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst3_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("CASCADE"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst4
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A4}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst4_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCIN(BCOUT3),
        .BCOUT(NLW_DSP48E2_inst4_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst4_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst4_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst4_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst4_OVERFLOW_UNCONNECTED),
        .P(NLW_DSP48E2_inst4_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_DSP48E2_inst4_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst4_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT3),
        .PCOUT(PCOUT4),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst4_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst4_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst5
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A5}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst5_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B5}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst5_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst5_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst5_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst5_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst5_OVERFLOW_UNCONNECTED),
        .P(NLW_DSP48E2_inst5_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_DSP48E2_inst5_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst5_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT4),
        .PCOUT(PCOUT5),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst5_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst5_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(2),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst6
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A6}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(ACOUT6),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B6}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst6_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst6_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst6_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst6_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst6_OVERFLOW_UNCONNECTED),
        .P({NLW_DSP48E2_inst6_P_UNCONNECTED[47:17],P6}),
        .PATTERNBDETECT(NLW_DSP48E2_inst6_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst6_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT5),
        .PCOUT(PCOUT6),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst6_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst6_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("CASCADE"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst7
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN(ACOUT6),
        .ACOUT(NLW_DSP48E2_inst7_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,B7}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst7_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst7_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst7_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst7_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst7_OVERFLOW_UNCONNECTED),
        .P(NLW_DSP48E2_inst7_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_DSP48E2_inst7_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst7_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT6),
        .PCOUT(PCOUT7),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst7_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst7_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst8
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A8}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst8_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B8}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst8_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst8_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst8_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst8_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst8_OVERFLOW_UNCONNECTED),
        .P(NLW_DSP48E2_inst8_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_DSP48E2_inst8_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst8_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT7),
        .PCOUT(PCOUT8),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst8_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst8_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst9
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,A9}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst9_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,B9}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst9_BCOUT_UNCONNECTED[17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst9_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst9_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst9_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst9_OVERFLOW_UNCONNECTED),
        .P(NLW_DSP48E2_inst9_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_DSP48E2_inst9_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst9_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT8),
        .PCOUT(PCOUT9),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(1'b0),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst9_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst9_XOROUT_UNCONNECTED[7:0]));
  delay_line__parameterized9 delayA10
       (.A(A[63:51]),
        .DATA_OUT(A10),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized12 delayA12
       (.A(A[50:34]),
        .DATA_OUT(A12),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized13 delayA13
       (.A(A[33:17]),
        .DATA_OUT(A13),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized15 delayA14
       (.A(A[50:34]),
        .DATA_OUT(A14),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized16 delayA15
       (.A(A[63:51]),
        .DATA_OUT(A15),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized2 delayA3
       (.A(A[33:17]),
        .DATA_OUT(A3),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized3 delayA4
       (.A(A[50:34]),
        .DATA_OUT(A4),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized4 delayA5
       (.A(A[33:17]),
        .DATA_OUT(A5),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized5 delayA6
       (.A(A[16:0]),
        .DATA_OUT(A6),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized7 delayA8
       (.A(A[33:17]),
        .DATA_OUT(A8),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized8 delayA9
       (.A(A[50:34]),
        .DATA_OUT(A9),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized10 delayB10
       (.B(B[16:0]),
        .DATA_OUT(B10),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized11 delayB11
       (.B(B[33:17]),
        .DATA_OUT(B11),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized12_0 delayB12
       (.B(B[50:34]),
        .DATA_OUT(B12),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized14 delayB13
       (.B(B[63:51]),
        .DATA_OUT(B13),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized17 delayB15
       (.B(B[50:34]),
        .DATA_OUT(B15),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized18 delayB16
       (.B(B[63:51]),
        .DATA_OUT(B16),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized2_1 delayB3
       (.B(B[16:0]),
        .DATA_OUT(B3),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized4_2 delayB5
       (.B(B[33:17]),
        .DATA_OUT(B5),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized5_3 delayB6
       (.B(B[50:34]),
        .DATA_OUT(B6),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized6 delayB7
       (.B(B[63:51]),
        .DATA_OUT(B7),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized7_4 delayB8
       (.B(B[50:34]),
        .DATA_OUT(B8),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized8_5 delayB9
       (.B(B[33:17]),
        .DATA_OUT(B9),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized0 delayC1
       (.C(C[16:0]),
        .DATA_OUT(C1),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized1 delayC2
       (.C(C[63:17]),
        .DATA_OUT(C2),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized20 delayP1
       (.DATA_IN(P1),
        .P(P[16:0]),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized19 delayP10
       (.DATA_IN(P10),
        .P(P[67:51]),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized3_6 delayP13
       (.DATA_IN(P13),
        .P(P[84:68]),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized0_7 delayP15
       (.DATA_IN(P15),
        .P(P[101:85]),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized15_8 delayP3
       (.DATA_IN(P3),
        .P(P[33:17]),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized11_9 delayP6
       (.DATA_IN(P6),
        .P(P[50:34]),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
endmodule

(* NotValidForBitStream *)
module maddcarry64
   (clk,
    ce,
    sclr,
    ap_start,
    A,
    B,
    C,
    P,
    ap_done);
  input clk;
  input ce;
  input sclr;
  input ap_start;
  input [63:0]A;
  input [63:0]B;
  input [63:0]C;
  output [63:0]P;
  output ap_done;

  wire [63:0]A;
  wire [15:0]A2_delayed;
  wire [63:0]A_IBUF;
  wire [63:0]B;
  wire [63:0]B_IBUF;
  wire [63:0]C;
  wire [15:0]C2_delayed;
  wire [3:3]CARRYOUT;
  wire [63:0]CARRY_REG;
  wire \CARRY_REG[63]_i_1_n_0 ;
  wire [63:0]C_IBUF;
  wire [63:0]P;
  wire [47:0]PCARRY1;
  wire [63:0]P_OBUF;
  wire Q;
  wire [127:0]S;
  wire ap_done;
  wire ap_done_OBUF;
  wire ap_start;
  wire ap_start_IBUF;
  wire ce;
  wire ce_IBUF;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire sclr;
  wire sclr_IBUF;
  wire start_carry;
  wire NLW_DSP48E2_inst1_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst1_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst1_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst1_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst1_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst1_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst1_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst1_BCOUT_UNCONNECTED;
  wire [2:0]NLW_DSP48E2_inst1_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst1_PCOUT_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst1_XOROUT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_CARRYCASCOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_MULTSIGNOUT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_OVERFLOW_UNCONNECTED;
  wire NLW_DSP48E2_inst2_PATTERNBDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_PATTERNDETECT_UNCONNECTED;
  wire NLW_DSP48E2_inst2_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_DSP48E2_inst2_ACOUT_UNCONNECTED;
  wire [17:0]NLW_DSP48E2_inst2_BCOUT_UNCONNECTED;
  wire [3:0]NLW_DSP48E2_inst2_CARRYOUT_UNCONNECTED;
  wire [47:16]NLW_DSP48E2_inst2_P_UNCONNECTED;
  wire [47:0]NLW_DSP48E2_inst2_PCOUT_UNCONNECTED;
  wire [7:0]NLW_DSP48E2_inst2_XOROUT_UNCONNECTED;
  wire NLW_SRLC32E_inst_Q31_UNCONNECTED;

  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[0]_inst 
       (.I(A[0]),
        .O(A_IBUF[0]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[10]_inst 
       (.I(A[10]),
        .O(A_IBUF[10]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[11]_inst 
       (.I(A[11]),
        .O(A_IBUF[11]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[12]_inst 
       (.I(A[12]),
        .O(A_IBUF[12]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[13]_inst 
       (.I(A[13]),
        .O(A_IBUF[13]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[14]_inst 
       (.I(A[14]),
        .O(A_IBUF[14]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[15]_inst 
       (.I(A[15]),
        .O(A_IBUF[15]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[16]_inst 
       (.I(A[16]),
        .O(A_IBUF[16]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[17]_inst 
       (.I(A[17]),
        .O(A_IBUF[17]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[18]_inst 
       (.I(A[18]),
        .O(A_IBUF[18]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[19]_inst 
       (.I(A[19]),
        .O(A_IBUF[19]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[1]_inst 
       (.I(A[1]),
        .O(A_IBUF[1]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[20]_inst 
       (.I(A[20]),
        .O(A_IBUF[20]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[21]_inst 
       (.I(A[21]),
        .O(A_IBUF[21]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[22]_inst 
       (.I(A[22]),
        .O(A_IBUF[22]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[23]_inst 
       (.I(A[23]),
        .O(A_IBUF[23]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[24]_inst 
       (.I(A[24]),
        .O(A_IBUF[24]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[25]_inst 
       (.I(A[25]),
        .O(A_IBUF[25]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[26]_inst 
       (.I(A[26]),
        .O(A_IBUF[26]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[27]_inst 
       (.I(A[27]),
        .O(A_IBUF[27]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[28]_inst 
       (.I(A[28]),
        .O(A_IBUF[28]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[29]_inst 
       (.I(A[29]),
        .O(A_IBUF[29]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[2]_inst 
       (.I(A[2]),
        .O(A_IBUF[2]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[30]_inst 
       (.I(A[30]),
        .O(A_IBUF[30]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[31]_inst 
       (.I(A[31]),
        .O(A_IBUF[31]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[32]_inst 
       (.I(A[32]),
        .O(A_IBUF[32]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[33]_inst 
       (.I(A[33]),
        .O(A_IBUF[33]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[34]_inst 
       (.I(A[34]),
        .O(A_IBUF[34]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[35]_inst 
       (.I(A[35]),
        .O(A_IBUF[35]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[36]_inst 
       (.I(A[36]),
        .O(A_IBUF[36]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[37]_inst 
       (.I(A[37]),
        .O(A_IBUF[37]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[38]_inst 
       (.I(A[38]),
        .O(A_IBUF[38]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[39]_inst 
       (.I(A[39]),
        .O(A_IBUF[39]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[3]_inst 
       (.I(A[3]),
        .O(A_IBUF[3]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[40]_inst 
       (.I(A[40]),
        .O(A_IBUF[40]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[41]_inst 
       (.I(A[41]),
        .O(A_IBUF[41]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[42]_inst 
       (.I(A[42]),
        .O(A_IBUF[42]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[43]_inst 
       (.I(A[43]),
        .O(A_IBUF[43]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[44]_inst 
       (.I(A[44]),
        .O(A_IBUF[44]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[45]_inst 
       (.I(A[45]),
        .O(A_IBUF[45]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[46]_inst 
       (.I(A[46]),
        .O(A_IBUF[46]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[47]_inst 
       (.I(A[47]),
        .O(A_IBUF[47]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[48]_inst 
       (.I(A[48]),
        .O(A_IBUF[48]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[49]_inst 
       (.I(A[49]),
        .O(A_IBUF[49]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[4]_inst 
       (.I(A[4]),
        .O(A_IBUF[4]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[50]_inst 
       (.I(A[50]),
        .O(A_IBUF[50]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[51]_inst 
       (.I(A[51]),
        .O(A_IBUF[51]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[52]_inst 
       (.I(A[52]),
        .O(A_IBUF[52]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[53]_inst 
       (.I(A[53]),
        .O(A_IBUF[53]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[54]_inst 
       (.I(A[54]),
        .O(A_IBUF[54]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[55]_inst 
       (.I(A[55]),
        .O(A_IBUF[55]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[56]_inst 
       (.I(A[56]),
        .O(A_IBUF[56]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[57]_inst 
       (.I(A[57]),
        .O(A_IBUF[57]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[58]_inst 
       (.I(A[58]),
        .O(A_IBUF[58]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[59]_inst 
       (.I(A[59]),
        .O(A_IBUF[59]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[5]_inst 
       (.I(A[5]),
        .O(A_IBUF[5]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[60]_inst 
       (.I(A[60]),
        .O(A_IBUF[60]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[61]_inst 
       (.I(A[61]),
        .O(A_IBUF[61]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[62]_inst 
       (.I(A[62]),
        .O(A_IBUF[62]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[63]_inst 
       (.I(A[63]),
        .O(A_IBUF[63]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[6]_inst 
       (.I(A[6]),
        .O(A_IBUF[6]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[7]_inst 
       (.I(A[7]),
        .O(A_IBUF[7]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[8]_inst 
       (.I(A[8]),
        .O(A_IBUF[8]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \A_IBUF[9]_inst 
       (.I(A[9]),
        .O(A_IBUF[9]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[0]_inst 
       (.I(B[0]),
        .O(B_IBUF[0]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[10]_inst 
       (.I(B[10]),
        .O(B_IBUF[10]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[11]_inst 
       (.I(B[11]),
        .O(B_IBUF[11]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[12]_inst 
       (.I(B[12]),
        .O(B_IBUF[12]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[13]_inst 
       (.I(B[13]),
        .O(B_IBUF[13]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[14]_inst 
       (.I(B[14]),
        .O(B_IBUF[14]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[15]_inst 
       (.I(B[15]),
        .O(B_IBUF[15]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[16]_inst 
       (.I(B[16]),
        .O(B_IBUF[16]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[17]_inst 
       (.I(B[17]),
        .O(B_IBUF[17]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[18]_inst 
       (.I(B[18]),
        .O(B_IBUF[18]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[19]_inst 
       (.I(B[19]),
        .O(B_IBUF[19]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[1]_inst 
       (.I(B[1]),
        .O(B_IBUF[1]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[20]_inst 
       (.I(B[20]),
        .O(B_IBUF[20]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[21]_inst 
       (.I(B[21]),
        .O(B_IBUF[21]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[22]_inst 
       (.I(B[22]),
        .O(B_IBUF[22]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[23]_inst 
       (.I(B[23]),
        .O(B_IBUF[23]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[24]_inst 
       (.I(B[24]),
        .O(B_IBUF[24]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[25]_inst 
       (.I(B[25]),
        .O(B_IBUF[25]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[26]_inst 
       (.I(B[26]),
        .O(B_IBUF[26]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[27]_inst 
       (.I(B[27]),
        .O(B_IBUF[27]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[28]_inst 
       (.I(B[28]),
        .O(B_IBUF[28]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[29]_inst 
       (.I(B[29]),
        .O(B_IBUF[29]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[2]_inst 
       (.I(B[2]),
        .O(B_IBUF[2]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[30]_inst 
       (.I(B[30]),
        .O(B_IBUF[30]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[31]_inst 
       (.I(B[31]),
        .O(B_IBUF[31]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[32]_inst 
       (.I(B[32]),
        .O(B_IBUF[32]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[33]_inst 
       (.I(B[33]),
        .O(B_IBUF[33]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[34]_inst 
       (.I(B[34]),
        .O(B_IBUF[34]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[35]_inst 
       (.I(B[35]),
        .O(B_IBUF[35]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[36]_inst 
       (.I(B[36]),
        .O(B_IBUF[36]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[37]_inst 
       (.I(B[37]),
        .O(B_IBUF[37]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[38]_inst 
       (.I(B[38]),
        .O(B_IBUF[38]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[39]_inst 
       (.I(B[39]),
        .O(B_IBUF[39]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[3]_inst 
       (.I(B[3]),
        .O(B_IBUF[3]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[40]_inst 
       (.I(B[40]),
        .O(B_IBUF[40]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[41]_inst 
       (.I(B[41]),
        .O(B_IBUF[41]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[42]_inst 
       (.I(B[42]),
        .O(B_IBUF[42]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[43]_inst 
       (.I(B[43]),
        .O(B_IBUF[43]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[44]_inst 
       (.I(B[44]),
        .O(B_IBUF[44]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[45]_inst 
       (.I(B[45]),
        .O(B_IBUF[45]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[46]_inst 
       (.I(B[46]),
        .O(B_IBUF[46]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[47]_inst 
       (.I(B[47]),
        .O(B_IBUF[47]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[48]_inst 
       (.I(B[48]),
        .O(B_IBUF[48]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[49]_inst 
       (.I(B[49]),
        .O(B_IBUF[49]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[4]_inst 
       (.I(B[4]),
        .O(B_IBUF[4]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[50]_inst 
       (.I(B[50]),
        .O(B_IBUF[50]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[51]_inst 
       (.I(B[51]),
        .O(B_IBUF[51]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[52]_inst 
       (.I(B[52]),
        .O(B_IBUF[52]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[53]_inst 
       (.I(B[53]),
        .O(B_IBUF[53]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[54]_inst 
       (.I(B[54]),
        .O(B_IBUF[54]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[55]_inst 
       (.I(B[55]),
        .O(B_IBUF[55]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[56]_inst 
       (.I(B[56]),
        .O(B_IBUF[56]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[57]_inst 
       (.I(B[57]),
        .O(B_IBUF[57]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[58]_inst 
       (.I(B[58]),
        .O(B_IBUF[58]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[59]_inst 
       (.I(B[59]),
        .O(B_IBUF[59]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[5]_inst 
       (.I(B[5]),
        .O(B_IBUF[5]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[60]_inst 
       (.I(B[60]),
        .O(B_IBUF[60]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[61]_inst 
       (.I(B[61]),
        .O(B_IBUF[61]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[62]_inst 
       (.I(B[62]),
        .O(B_IBUF[62]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[63]_inst 
       (.I(B[63]),
        .O(B_IBUF[63]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[6]_inst 
       (.I(B[6]),
        .O(B_IBUF[6]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[7]_inst 
       (.I(B[7]),
        .O(B_IBUF[7]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[8]_inst 
       (.I(B[8]),
        .O(B_IBUF[8]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \B_IBUF[9]_inst 
       (.I(B[9]),
        .O(B_IBUF[9]));
  LUT2 #(
    .INIT(4'hB)) 
    \CARRY_REG[63]_i_1 
       (.I0(sclr_IBUF),
        .I1(start_carry),
        .O(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[64]),
        .Q(CARRY_REG[0]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[74]),
        .Q(CARRY_REG[10]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[75]),
        .Q(CARRY_REG[11]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[76]),
        .Q(CARRY_REG[12]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[77]),
        .Q(CARRY_REG[13]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[78]),
        .Q(CARRY_REG[14]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[79]),
        .Q(CARRY_REG[15]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[80]),
        .Q(CARRY_REG[16]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[17] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[81]),
        .Q(CARRY_REG[17]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[18] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[82]),
        .Q(CARRY_REG[18]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[19] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[83]),
        .Q(CARRY_REG[19]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[65]),
        .Q(CARRY_REG[1]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[20] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[84]),
        .Q(CARRY_REG[20]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[21] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[85]),
        .Q(CARRY_REG[21]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[22] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[86]),
        .Q(CARRY_REG[22]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[23] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[87]),
        .Q(CARRY_REG[23]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[24] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[88]),
        .Q(CARRY_REG[24]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[25] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[89]),
        .Q(CARRY_REG[25]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[26] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[90]),
        .Q(CARRY_REG[26]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[27] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[91]),
        .Q(CARRY_REG[27]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[28] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[92]),
        .Q(CARRY_REG[28]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[29] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[93]),
        .Q(CARRY_REG[29]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[66]),
        .Q(CARRY_REG[2]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[30] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[94]),
        .Q(CARRY_REG[30]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[31] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[95]),
        .Q(CARRY_REG[31]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[32] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[96]),
        .Q(CARRY_REG[32]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[33] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[97]),
        .Q(CARRY_REG[33]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[34] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[98]),
        .Q(CARRY_REG[34]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[35] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[99]),
        .Q(CARRY_REG[35]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[36] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[100]),
        .Q(CARRY_REG[36]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[37] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[101]),
        .Q(CARRY_REG[37]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[38] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[102]),
        .Q(CARRY_REG[38]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[39] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[103]),
        .Q(CARRY_REG[39]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[67]),
        .Q(CARRY_REG[3]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[40] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[104]),
        .Q(CARRY_REG[40]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[41] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[105]),
        .Q(CARRY_REG[41]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[42] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[106]),
        .Q(CARRY_REG[42]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[43] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[107]),
        .Q(CARRY_REG[43]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[44] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[108]),
        .Q(CARRY_REG[44]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[45] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[109]),
        .Q(CARRY_REG[45]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[46] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[110]),
        .Q(CARRY_REG[46]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[47] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[111]),
        .Q(CARRY_REG[47]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[48] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[112]),
        .Q(CARRY_REG[48]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[49] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[113]),
        .Q(CARRY_REG[49]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[68]),
        .Q(CARRY_REG[4]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[50] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[114]),
        .Q(CARRY_REG[50]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[51] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[115]),
        .Q(CARRY_REG[51]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[52] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[116]),
        .Q(CARRY_REG[52]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[53] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[117]),
        .Q(CARRY_REG[53]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[54] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[118]),
        .Q(CARRY_REG[54]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[55] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[119]),
        .Q(CARRY_REG[55]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[56] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[120]),
        .Q(CARRY_REG[56]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[57] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[121]),
        .Q(CARRY_REG[57]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[58] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[122]),
        .Q(CARRY_REG[58]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[59] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[123]),
        .Q(CARRY_REG[59]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[69]),
        .Q(CARRY_REG[5]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[60] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[124]),
        .Q(CARRY_REG[60]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[61] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[125]),
        .Q(CARRY_REG[61]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[62] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[126]),
        .Q(CARRY_REG[62]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[63] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[127]),
        .Q(CARRY_REG[63]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[70]),
        .Q(CARRY_REG[6]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[71]),
        .Q(CARRY_REG[7]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[72]),
        .Q(CARRY_REG[8]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \CARRY_REG_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(S[73]),
        .Q(CARRY_REG[9]),
        .R(\CARRY_REG[63]_i_1_n_0 ));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[0]_inst 
       (.I(C[0]),
        .O(C_IBUF[0]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[10]_inst 
       (.I(C[10]),
        .O(C_IBUF[10]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[11]_inst 
       (.I(C[11]),
        .O(C_IBUF[11]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[12]_inst 
       (.I(C[12]),
        .O(C_IBUF[12]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[13]_inst 
       (.I(C[13]),
        .O(C_IBUF[13]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[14]_inst 
       (.I(C[14]),
        .O(C_IBUF[14]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[15]_inst 
       (.I(C[15]),
        .O(C_IBUF[15]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[16]_inst 
       (.I(C[16]),
        .O(C_IBUF[16]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[17]_inst 
       (.I(C[17]),
        .O(C_IBUF[17]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[18]_inst 
       (.I(C[18]),
        .O(C_IBUF[18]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[19]_inst 
       (.I(C[19]),
        .O(C_IBUF[19]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[1]_inst 
       (.I(C[1]),
        .O(C_IBUF[1]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[20]_inst 
       (.I(C[20]),
        .O(C_IBUF[20]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[21]_inst 
       (.I(C[21]),
        .O(C_IBUF[21]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[22]_inst 
       (.I(C[22]),
        .O(C_IBUF[22]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[23]_inst 
       (.I(C[23]),
        .O(C_IBUF[23]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[24]_inst 
       (.I(C[24]),
        .O(C_IBUF[24]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[25]_inst 
       (.I(C[25]),
        .O(C_IBUF[25]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[26]_inst 
       (.I(C[26]),
        .O(C_IBUF[26]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[27]_inst 
       (.I(C[27]),
        .O(C_IBUF[27]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[28]_inst 
       (.I(C[28]),
        .O(C_IBUF[28]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[29]_inst 
       (.I(C[29]),
        .O(C_IBUF[29]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[2]_inst 
       (.I(C[2]),
        .O(C_IBUF[2]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[30]_inst 
       (.I(C[30]),
        .O(C_IBUF[30]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[31]_inst 
       (.I(C[31]),
        .O(C_IBUF[31]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[32]_inst 
       (.I(C[32]),
        .O(C_IBUF[32]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[33]_inst 
       (.I(C[33]),
        .O(C_IBUF[33]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[34]_inst 
       (.I(C[34]),
        .O(C_IBUF[34]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[35]_inst 
       (.I(C[35]),
        .O(C_IBUF[35]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[36]_inst 
       (.I(C[36]),
        .O(C_IBUF[36]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[37]_inst 
       (.I(C[37]),
        .O(C_IBUF[37]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[38]_inst 
       (.I(C[38]),
        .O(C_IBUF[38]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[39]_inst 
       (.I(C[39]),
        .O(C_IBUF[39]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[3]_inst 
       (.I(C[3]),
        .O(C_IBUF[3]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[40]_inst 
       (.I(C[40]),
        .O(C_IBUF[40]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[41]_inst 
       (.I(C[41]),
        .O(C_IBUF[41]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[42]_inst 
       (.I(C[42]),
        .O(C_IBUF[42]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[43]_inst 
       (.I(C[43]),
        .O(C_IBUF[43]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[44]_inst 
       (.I(C[44]),
        .O(C_IBUF[44]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[45]_inst 
       (.I(C[45]),
        .O(C_IBUF[45]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[46]_inst 
       (.I(C[46]),
        .O(C_IBUF[46]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[47]_inst 
       (.I(C[47]),
        .O(C_IBUF[47]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[48]_inst 
       (.I(C[48]),
        .O(C_IBUF[48]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[49]_inst 
       (.I(C[49]),
        .O(C_IBUF[49]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[4]_inst 
       (.I(C[4]),
        .O(C_IBUF[4]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[50]_inst 
       (.I(C[50]),
        .O(C_IBUF[50]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[51]_inst 
       (.I(C[51]),
        .O(C_IBUF[51]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[52]_inst 
       (.I(C[52]),
        .O(C_IBUF[52]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[53]_inst 
       (.I(C[53]),
        .O(C_IBUF[53]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[54]_inst 
       (.I(C[54]),
        .O(C_IBUF[54]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[55]_inst 
       (.I(C[55]),
        .O(C_IBUF[55]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[56]_inst 
       (.I(C[56]),
        .O(C_IBUF[56]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[57]_inst 
       (.I(C[57]),
        .O(C_IBUF[57]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[58]_inst 
       (.I(C[58]),
        .O(C_IBUF[58]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[59]_inst 
       (.I(C[59]),
        .O(C_IBUF[59]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[5]_inst 
       (.I(C[5]),
        .O(C_IBUF[5]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[60]_inst 
       (.I(C[60]),
        .O(C_IBUF[60]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[61]_inst 
       (.I(C[61]),
        .O(C_IBUF[61]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[62]_inst 
       (.I(C[62]),
        .O(C_IBUF[62]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[63]_inst 
       (.I(C[63]),
        .O(C_IBUF[63]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[6]_inst 
       (.I(C[6]),
        .O(C_IBUF[6]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[7]_inst 
       (.I(C[7]),
        .O(C_IBUF[7]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[8]_inst 
       (.I(C[8]),
        .O(C_IBUF[8]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \C_IBUF[9]_inst 
       (.I(C[9]),
        .O(C_IBUF[9]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("NONE"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst1
       (.A(S[47:18]),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst1_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B(S[17:0]),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst1_BCOUT_UNCONNECTED[17:0]),
        .C(CARRY_REG[47:0]),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst1_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT({CARRYOUT,NLW_DSP48E2_inst1_CARRYOUT_UNCONNECTED[2:0]}),
        .CEA1(1'b0),
        .CEA2(ce_IBUF),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(ce_IBUF),
        .CEC(ce_IBUF),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst1_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst1_OVERFLOW_UNCONNECTED),
        .P(PCARRY1),
        .PATTERNBDETECT(NLW_DSP48E2_inst1_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst1_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_DSP48E2_inst1_PCOUT_UNCONNECTED[47:0]),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(sclr_IBUF),
        .RSTCTRL(sclr_IBUF),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst1_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst1_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AMULTSEL("AD"),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(2),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    DSP48E2_inst2
       (.A({1'b0,1'b0,1'b0,A2_delayed,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_DSP48E2_inst2_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_DSP48E2_inst2_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,C2_delayed,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_DSP48E2_inst2_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b1,1'b0,1'b0}),
        .CARRYOUT(NLW_DSP48E2_inst2_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ce_IBUF),
        .CEA2(ce_IBUF),
        .CEAD(ce_IBUF),
        .CEALUMODE(1'b0),
        .CEB1(ce_IBUF),
        .CEB2(ce_IBUF),
        .CEC(ce_IBUF),
        .CECARRYIN(1'b0),
        .CECTRL(ce_IBUF),
        .CED(ce_IBUF),
        .CEINMODE(1'b0),
        .CEM(ce_IBUF),
        .CEP(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,CARRYOUT,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b1,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_DSP48E2_inst2_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_DSP48E2_inst2_OVERFLOW_UNCONNECTED),
        .P({NLW_DSP48E2_inst2_P_UNCONNECTED[47:16],P_OBUF[63:48]}),
        .PATTERNBDETECT(NLW_DSP48E2_inst2_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_DSP48E2_inst2_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_DSP48E2_inst2_PCOUT_UNCONNECTED[47:0]),
        .RSTA(sclr_IBUF),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(sclr_IBUF),
        .RSTC(sclr_IBUF),
        .RSTCTRL(sclr_IBUF),
        .RSTD(sclr_IBUF),
        .RSTINMODE(1'b0),
        .RSTM(sclr_IBUF),
        .RSTP(sclr_IBUF),
        .UNDERFLOW(NLW_DSP48E2_inst2_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_DSP48E2_inst2_XOROUT_UNCONNECTED[7:0]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  FDRE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b0),
    .IS_D_INVERTED(1'b0),
    .IS_R_INVERTED(1'b0)) 
    FDRE_inst
       (.C(clk_IBUF_BUFG),
        .CE(ce_IBUF),
        .D(Q),
        .Q(start_carry),
        .R(sclr_IBUF));
  OBUF \P_OBUF[0]_inst 
       (.I(P_OBUF[0]),
        .O(P[0]));
  OBUF \P_OBUF[10]_inst 
       (.I(P_OBUF[10]),
        .O(P[10]));
  OBUF \P_OBUF[11]_inst 
       (.I(P_OBUF[11]),
        .O(P[11]));
  OBUF \P_OBUF[12]_inst 
       (.I(P_OBUF[12]),
        .O(P[12]));
  OBUF \P_OBUF[13]_inst 
       (.I(P_OBUF[13]),
        .O(P[13]));
  OBUF \P_OBUF[14]_inst 
       (.I(P_OBUF[14]),
        .O(P[14]));
  OBUF \P_OBUF[15]_inst 
       (.I(P_OBUF[15]),
        .O(P[15]));
  OBUF \P_OBUF[16]_inst 
       (.I(P_OBUF[16]),
        .O(P[16]));
  OBUF \P_OBUF[17]_inst 
       (.I(P_OBUF[17]),
        .O(P[17]));
  OBUF \P_OBUF[18]_inst 
       (.I(P_OBUF[18]),
        .O(P[18]));
  OBUF \P_OBUF[19]_inst 
       (.I(P_OBUF[19]),
        .O(P[19]));
  OBUF \P_OBUF[1]_inst 
       (.I(P_OBUF[1]),
        .O(P[1]));
  OBUF \P_OBUF[20]_inst 
       (.I(P_OBUF[20]),
        .O(P[20]));
  OBUF \P_OBUF[21]_inst 
       (.I(P_OBUF[21]),
        .O(P[21]));
  OBUF \P_OBUF[22]_inst 
       (.I(P_OBUF[22]),
        .O(P[22]));
  OBUF \P_OBUF[23]_inst 
       (.I(P_OBUF[23]),
        .O(P[23]));
  OBUF \P_OBUF[24]_inst 
       (.I(P_OBUF[24]),
        .O(P[24]));
  OBUF \P_OBUF[25]_inst 
       (.I(P_OBUF[25]),
        .O(P[25]));
  OBUF \P_OBUF[26]_inst 
       (.I(P_OBUF[26]),
        .O(P[26]));
  OBUF \P_OBUF[27]_inst 
       (.I(P_OBUF[27]),
        .O(P[27]));
  OBUF \P_OBUF[28]_inst 
       (.I(P_OBUF[28]),
        .O(P[28]));
  OBUF \P_OBUF[29]_inst 
       (.I(P_OBUF[29]),
        .O(P[29]));
  OBUF \P_OBUF[2]_inst 
       (.I(P_OBUF[2]),
        .O(P[2]));
  OBUF \P_OBUF[30]_inst 
       (.I(P_OBUF[30]),
        .O(P[30]));
  OBUF \P_OBUF[31]_inst 
       (.I(P_OBUF[31]),
        .O(P[31]));
  OBUF \P_OBUF[32]_inst 
       (.I(P_OBUF[32]),
        .O(P[32]));
  OBUF \P_OBUF[33]_inst 
       (.I(P_OBUF[33]),
        .O(P[33]));
  OBUF \P_OBUF[34]_inst 
       (.I(P_OBUF[34]),
        .O(P[34]));
  OBUF \P_OBUF[35]_inst 
       (.I(P_OBUF[35]),
        .O(P[35]));
  OBUF \P_OBUF[36]_inst 
       (.I(P_OBUF[36]),
        .O(P[36]));
  OBUF \P_OBUF[37]_inst 
       (.I(P_OBUF[37]),
        .O(P[37]));
  OBUF \P_OBUF[38]_inst 
       (.I(P_OBUF[38]),
        .O(P[38]));
  OBUF \P_OBUF[39]_inst 
       (.I(P_OBUF[39]),
        .O(P[39]));
  OBUF \P_OBUF[3]_inst 
       (.I(P_OBUF[3]),
        .O(P[3]));
  OBUF \P_OBUF[40]_inst 
       (.I(P_OBUF[40]),
        .O(P[40]));
  OBUF \P_OBUF[41]_inst 
       (.I(P_OBUF[41]),
        .O(P[41]));
  OBUF \P_OBUF[42]_inst 
       (.I(P_OBUF[42]),
        .O(P[42]));
  OBUF \P_OBUF[43]_inst 
       (.I(P_OBUF[43]),
        .O(P[43]));
  OBUF \P_OBUF[44]_inst 
       (.I(P_OBUF[44]),
        .O(P[44]));
  OBUF \P_OBUF[45]_inst 
       (.I(P_OBUF[45]),
        .O(P[45]));
  OBUF \P_OBUF[46]_inst 
       (.I(P_OBUF[46]),
        .O(P[46]));
  OBUF \P_OBUF[47]_inst 
       (.I(P_OBUF[47]),
        .O(P[47]));
  OBUF \P_OBUF[48]_inst 
       (.I(P_OBUF[48]),
        .O(P[48]));
  OBUF \P_OBUF[49]_inst 
       (.I(P_OBUF[49]),
        .O(P[49]));
  OBUF \P_OBUF[4]_inst 
       (.I(P_OBUF[4]),
        .O(P[4]));
  OBUF \P_OBUF[50]_inst 
       (.I(P_OBUF[50]),
        .O(P[50]));
  OBUF \P_OBUF[51]_inst 
       (.I(P_OBUF[51]),
        .O(P[51]));
  OBUF \P_OBUF[52]_inst 
       (.I(P_OBUF[52]),
        .O(P[52]));
  OBUF \P_OBUF[53]_inst 
       (.I(P_OBUF[53]),
        .O(P[53]));
  OBUF \P_OBUF[54]_inst 
       (.I(P_OBUF[54]),
        .O(P[54]));
  OBUF \P_OBUF[55]_inst 
       (.I(P_OBUF[55]),
        .O(P[55]));
  OBUF \P_OBUF[56]_inst 
       (.I(P_OBUF[56]),
        .O(P[56]));
  OBUF \P_OBUF[57]_inst 
       (.I(P_OBUF[57]),
        .O(P[57]));
  OBUF \P_OBUF[58]_inst 
       (.I(P_OBUF[58]),
        .O(P[58]));
  OBUF \P_OBUF[59]_inst 
       (.I(P_OBUF[59]),
        .O(P[59]));
  OBUF \P_OBUF[5]_inst 
       (.I(P_OBUF[5]),
        .O(P[5]));
  OBUF \P_OBUF[60]_inst 
       (.I(P_OBUF[60]),
        .O(P[60]));
  OBUF \P_OBUF[61]_inst 
       (.I(P_OBUF[61]),
        .O(P[61]));
  OBUF \P_OBUF[62]_inst 
       (.I(P_OBUF[62]),
        .O(P[62]));
  OBUF \P_OBUF[63]_inst 
       (.I(P_OBUF[63]),
        .O(P[63]));
  OBUF \P_OBUF[6]_inst 
       (.I(P_OBUF[6]),
        .O(P[6]));
  OBUF \P_OBUF[7]_inst 
       (.I(P_OBUF[7]),
        .O(P[7]));
  OBUF \P_OBUF[8]_inst 
       (.I(P_OBUF[8]),
        .O(P[8]));
  OBUF \P_OBUF[9]_inst 
       (.I(P_OBUF[9]),
        .O(P[9]));
  (* BOX_TYPE = "PRIMITIVE" *) 
  (* srl_name = "SRLC32E_inst" *) 
  SRLC32E #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    SRLC32E_inst
       (.A({1'b1,1'b0,1'b0,1'b0,1'b1}),
        .CE(ce_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(ap_start_IBUF),
        .Q(Q),
        .Q31(NLW_SRLC32E_inst_Q31_UNCONNECTED));
  OBUF ap_done_OBUF_inst
       (.I(ap_done_OBUF),
        .O(ap_done));
  IBUF #(
    .CCIO_EN("TRUE")) 
    ap_start_IBUF_inst
       (.I(ap_start),
        .O(ap_start_IBUF));
  IBUF #(
    .CCIO_EN("TRUE")) 
    ce_IBUF_inst
       (.I(ce),
        .O(ce_IBUF));
  (* XILINX_LEGACY_PRIM = "BUFG" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:CE" *) 
  BUFGCE #(
    .CE_TYPE("ASYNC"),
    .SIM_DEVICE("ULTRASCALE_PLUS"),
    .STARTUP_SYNC("FALSE")) 
    clk_IBUF_BUFG_inst
       (.CE(1'b1),
        .I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF #(
    .CCIO_EN("TRUE")) 
    clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  delay_line__parameterized22 delayDSP2_A
       (.DATA_IN(S[63:48]),
        .DATA_OUT(A2_delayed),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized23 delayDSP2_C
       (.DATA_OUT(C2_delayed),
        .Q(CARRY_REG[63:48]),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line delayDone
       (.DATA_IN(start_carry),
        .DATA_OUT(ap_done_OBUF),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  delay_line__parameterized21 delayPCARRY1
       (.DATA_IN(PCARRY1),
        .DATA_OUT(P_OBUF[47:0]),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG));
  madd64 madd64_inst
       (.A(A_IBUF),
        .B(B_IBUF),
        .C(C_IBUF),
        .P(S),
        .ce_IBUF(ce_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .sclr_IBUF(sclr_IBUF));
  IBUF #(
    .CCIO_EN("TRUE")) 
    sclr_IBUF_inst
       (.I(sclr),
        .O(sclr_IBUF));
endmodule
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
