// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Apr 24 15:23:02 2024
// Host        : LaptopYang running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               D:/Place_for_file/FPGA_files/Lab2-exercise5/paradigm_project.sim/sim_1/impl/timing/xsim/tb_Fibonacci_function_time_impl.v
// Design      : Fibonacci_function
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "c0fd5a8f" *) 
(* NotValidForBitStream *)
module Fibonacci_function
   (clock,
    reset,
    n,
    result,
    ready);
  input clock;
  input reset;
  input [5:0]n;
  output [51:0]result;
  output ready;

  wire \FSM_sequential_state_reg[1]_i_3_n_0 ;
  wire \FSM_sequential_state_reg_reg_n_0_[1] ;
  wire a_next;
  wire [51:0]a_reg;
  wire \a_reg[0]_i_1_n_0 ;
  wire b_next;
  wire [0:0]b_next__0;
  wire [51:0]b_reg;
  wire \b_reg[10]_i_1_n_0 ;
  wire \b_reg[11]_i_1_n_0 ;
  wire \b_reg[11]_i_3_n_0 ;
  wire \b_reg[11]_i_4_n_0 ;
  wire \b_reg[11]_i_5_n_0 ;
  wire \b_reg[11]_i_6_n_0 ;
  wire \b_reg[12]_i_1_n_0 ;
  wire \b_reg[13]_i_1_n_0 ;
  wire \b_reg[14]_i_1_n_0 ;
  wire \b_reg[15]_i_1_n_0 ;
  wire \b_reg[15]_i_3_n_0 ;
  wire \b_reg[15]_i_4_n_0 ;
  wire \b_reg[15]_i_5_n_0 ;
  wire \b_reg[15]_i_6_n_0 ;
  wire \b_reg[16]_i_1_n_0 ;
  wire \b_reg[17]_i_1_n_0 ;
  wire \b_reg[18]_i_1_n_0 ;
  wire \b_reg[19]_i_1_n_0 ;
  wire \b_reg[19]_i_3_n_0 ;
  wire \b_reg[19]_i_4_n_0 ;
  wire \b_reg[19]_i_5_n_0 ;
  wire \b_reg[19]_i_6_n_0 ;
  wire \b_reg[1]_i_1_n_0 ;
  wire \b_reg[20]_i_1_n_0 ;
  wire \b_reg[21]_i_1_n_0 ;
  wire \b_reg[22]_i_1_n_0 ;
  wire \b_reg[23]_i_1_n_0 ;
  wire \b_reg[23]_i_3_n_0 ;
  wire \b_reg[23]_i_4_n_0 ;
  wire \b_reg[23]_i_5_n_0 ;
  wire \b_reg[23]_i_6_n_0 ;
  wire \b_reg[24]_i_1_n_0 ;
  wire \b_reg[25]_i_1_n_0 ;
  wire \b_reg[26]_i_1_n_0 ;
  wire \b_reg[27]_i_1_n_0 ;
  wire \b_reg[27]_i_3_n_0 ;
  wire \b_reg[27]_i_4_n_0 ;
  wire \b_reg[27]_i_5_n_0 ;
  wire \b_reg[27]_i_6_n_0 ;
  wire \b_reg[28]_i_1_n_0 ;
  wire \b_reg[29]_i_1_n_0 ;
  wire \b_reg[2]_i_1_n_0 ;
  wire \b_reg[30]_i_1_n_0 ;
  wire \b_reg[31]_i_1_n_0 ;
  wire \b_reg[31]_i_3_n_0 ;
  wire \b_reg[31]_i_4_n_0 ;
  wire \b_reg[31]_i_5_n_0 ;
  wire \b_reg[31]_i_6_n_0 ;
  wire \b_reg[32]_i_1_n_0 ;
  wire \b_reg[33]_i_1_n_0 ;
  wire \b_reg[34]_i_1_n_0 ;
  wire \b_reg[35]_i_1_n_0 ;
  wire \b_reg[35]_i_3_n_0 ;
  wire \b_reg[35]_i_4_n_0 ;
  wire \b_reg[35]_i_5_n_0 ;
  wire \b_reg[35]_i_6_n_0 ;
  wire \b_reg[36]_i_1_n_0 ;
  wire \b_reg[37]_i_1_n_0 ;
  wire \b_reg[38]_i_1_n_0 ;
  wire \b_reg[39]_i_1_n_0 ;
  wire \b_reg[39]_i_3_n_0 ;
  wire \b_reg[39]_i_4_n_0 ;
  wire \b_reg[39]_i_5_n_0 ;
  wire \b_reg[39]_i_6_n_0 ;
  wire \b_reg[3]_i_1_n_0 ;
  wire \b_reg[3]_i_3_n_0 ;
  wire \b_reg[3]_i_4_n_0 ;
  wire \b_reg[3]_i_5_n_0 ;
  wire \b_reg[3]_i_6_n_0 ;
  wire \b_reg[40]_i_1_n_0 ;
  wire \b_reg[41]_i_1_n_0 ;
  wire \b_reg[42]_i_1_n_0 ;
  wire \b_reg[43]_i_1_n_0 ;
  wire \b_reg[43]_i_3_n_0 ;
  wire \b_reg[43]_i_4_n_0 ;
  wire \b_reg[43]_i_5_n_0 ;
  wire \b_reg[43]_i_6_n_0 ;
  wire \b_reg[44]_i_1_n_0 ;
  wire \b_reg[45]_i_1_n_0 ;
  wire \b_reg[46]_i_1_n_0 ;
  wire \b_reg[47]_i_1_n_0 ;
  wire \b_reg[47]_i_3_n_0 ;
  wire \b_reg[47]_i_4_n_0 ;
  wire \b_reg[47]_i_5_n_0 ;
  wire \b_reg[47]_i_6_n_0 ;
  wire \b_reg[48]_i_1_n_0 ;
  wire \b_reg[49]_i_1_n_0 ;
  wire \b_reg[4]_i_1_n_0 ;
  wire \b_reg[50]_i_1_n_0 ;
  wire \b_reg[51]_i_1_n_0 ;
  wire \b_reg[51]_i_3_n_0 ;
  wire \b_reg[51]_i_4_n_0 ;
  wire \b_reg[51]_i_5_n_0 ;
  wire \b_reg[51]_i_6_n_0 ;
  wire \b_reg[5]_i_1_n_0 ;
  wire \b_reg[6]_i_1_n_0 ;
  wire \b_reg[7]_i_1_n_0 ;
  wire \b_reg[7]_i_3_n_0 ;
  wire \b_reg[7]_i_4_n_0 ;
  wire \b_reg[7]_i_5_n_0 ;
  wire \b_reg[7]_i_6_n_0 ;
  wire \b_reg[8]_i_1_n_0 ;
  wire \b_reg[9]_i_1_n_0 ;
  wire \b_reg_reg[11]_i_2_n_0 ;
  wire \b_reg_reg[15]_i_2_n_0 ;
  wire \b_reg_reg[19]_i_2_n_0 ;
  wire \b_reg_reg[23]_i_2_n_0 ;
  wire \b_reg_reg[27]_i_2_n_0 ;
  wire \b_reg_reg[31]_i_2_n_0 ;
  wire \b_reg_reg[35]_i_2_n_0 ;
  wire \b_reg_reg[39]_i_2_n_0 ;
  wire \b_reg_reg[3]_i_2_n_0 ;
  wire \b_reg_reg[43]_i_2_n_0 ;
  wire \b_reg_reg[47]_i_2_n_0 ;
  wire \b_reg_reg[7]_i_2_n_0 ;
  wire clock;
  wire clock_IBUF;
  wire clock_IBUF_BUFG;
  wire [51:0]in7;
  wire [5:0]n;
  wire [5:0]n_IBUF;
  wire n_next;
  wire [5:0]n_reg;
  wire \n_reg[0]_C_i_1_n_0 ;
  wire \n_reg[0]_P_i_1_n_0 ;
  wire \n_reg[1]_C_i_1_n_0 ;
  wire \n_reg[1]_P_i_1_n_0 ;
  wire \n_reg[2]_C_i_1_n_0 ;
  wire \n_reg[2]_P_i_1_n_0 ;
  wire \n_reg[3]_C_i_1_n_0 ;
  wire \n_reg[3]_P_i_1_n_0 ;
  wire \n_reg[4]_C_i_1_n_0 ;
  wire \n_reg[4]_P_i_1_n_0 ;
  wire \n_reg[4]_P_i_2_n_0 ;
  wire \n_reg[4]_P_i_4_n_0 ;
  wire \n_reg[5]_C_i_1_n_0 ;
  wire \n_reg[5]_C_i_2_n_0 ;
  wire \n_reg[5]_C_i_3_n_0 ;
  wire \n_reg[5]_P_i_2_n_0 ;
  wire \n_reg[5]_P_i_4_n_0 ;
  wire \n_reg_reg[0]_C_n_0 ;
  wire \n_reg_reg[0]_LDC_i_1_n_0 ;
  wire \n_reg_reg[0]_LDC_i_2_n_0 ;
  wire \n_reg_reg[0]_LDC_n_0 ;
  wire \n_reg_reg[0]_P_n_0 ;
  wire \n_reg_reg[1]_C_n_0 ;
  wire \n_reg_reg[1]_LDC_i_1_n_0 ;
  wire \n_reg_reg[1]_LDC_i_2_n_0 ;
  wire \n_reg_reg[1]_LDC_n_0 ;
  wire \n_reg_reg[1]_P_n_0 ;
  wire \n_reg_reg[2]_C_n_0 ;
  wire \n_reg_reg[2]_LDC_i_1_n_0 ;
  wire \n_reg_reg[2]_LDC_i_2_n_0 ;
  wire \n_reg_reg[2]_LDC_n_0 ;
  wire \n_reg_reg[2]_P_n_0 ;
  wire \n_reg_reg[3]_C_n_0 ;
  wire \n_reg_reg[3]_LDC_i_1_n_0 ;
  wire \n_reg_reg[3]_LDC_i_2_n_0 ;
  wire \n_reg_reg[3]_LDC_n_0 ;
  wire \n_reg_reg[3]_P_n_0 ;
  wire \n_reg_reg[4]_C_n_0 ;
  wire \n_reg_reg[4]_LDC_i_1_n_0 ;
  wire \n_reg_reg[4]_LDC_i_2_n_0 ;
  wire \n_reg_reg[4]_LDC_n_0 ;
  wire \n_reg_reg[4]_P_n_0 ;
  wire \n_reg_reg[5]_C_n_0 ;
  wire \n_reg_reg[5]_LDC_i_1_n_0 ;
  wire \n_reg_reg[5]_LDC_i_2_n_0 ;
  wire \n_reg_reg[5]_LDC_n_0 ;
  wire \n_reg_reg[5]_P_n_0 ;
  wire [51:0]output1_next0_in;
  wire \output1_reg[51]_i_2_n_0 ;
  wire \output1_reg[51]_i_3_n_0 ;
  wire \output1_reg[51]_i_4_n_0 ;
  wire ready;
  wire ready_OBUF;
  wire reset;
  wire reset_IBUF;
  wire [51:0]result;
  wire [51:0]result_OBUF;
  wire start_reg;
  wire [1:0]state_next;
  wire [2:0]\NLW_b_reg_reg[11]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[15]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[19]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[23]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[27]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[31]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[35]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[39]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[3]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[43]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[47]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_b_reg_reg[51]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_b_reg_reg[7]_i_2_CO_UNCONNECTED ;

initial begin
 $sdf_annotate("tb_Fibonacci_function_time_impl.sdf",,,,"tool_control");
end
  LUT6 #(
    .INIT(64'h00F800FF00F80000)) 
    \FSM_sequential_state_reg[0]_i_1 
       (.I0(n_reg[1]),
        .I1(n_reg[0]),
        .I2(\FSM_sequential_state_reg[1]_i_3_n_0 ),
        .I3(b_next),
        .I4(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I5(start_reg),
        .O(state_next[0]));
  LUT5 #(
    .INIT(32'hEEFCF0F0)) 
    \FSM_sequential_state_reg[1]_i_1 
       (.I0(n_reg[0]),
        .I1(\FSM_sequential_state_reg[1]_i_3_n_0 ),
        .I2(b_next),
        .I3(n_reg[1]),
        .I4(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .O(state_next[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \FSM_sequential_state_reg[1]_i_2 
       (.I0(\n_reg_reg[0]_P_n_0 ),
        .I1(\n_reg_reg[0]_LDC_n_0 ),
        .I2(\n_reg_reg[0]_C_n_0 ),
        .O(n_reg[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFFFFFFB8)) 
    \FSM_sequential_state_reg[1]_i_3 
       (.I0(\n_reg_reg[4]_P_n_0 ),
        .I1(\n_reg_reg[4]_LDC_n_0 ),
        .I2(\n_reg_reg[4]_C_n_0 ),
        .I3(\n_reg[4]_P_i_4_n_0 ),
        .I4(n_reg[5]),
        .O(\FSM_sequential_state_reg[1]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \FSM_sequential_state_reg[1]_i_4 
       (.I0(\n_reg_reg[1]_P_n_0 ),
        .I1(\n_reg_reg[1]_LDC_n_0 ),
        .I2(\n_reg_reg[1]_C_n_0 ),
        .O(n_reg[1]));
  (* FSM_ENCODED_STATES = "load:01,op2:11,op1:10,idle:00" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg_reg[0] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .CLR(reset_IBUF),
        .D(state_next[0]),
        .Q(b_next));
  (* FSM_ENCODED_STATES = "load:01,op2:11,op1:10,idle:00" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg_reg[1] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .CLR(reset_IBUF),
        .D(state_next[1]),
        .Q(\FSM_sequential_state_reg_reg_n_0_[1] ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \a_reg[0]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[0]),
        .O(\a_reg[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \a_reg[51]_i_1 
       (.I0(b_next),
        .I1(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .O(a_next));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[0] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\a_reg[0]_i_1_n_0 ),
        .Q(a_reg[0]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[10] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[10]_i_1_n_0 ),
        .Q(a_reg[10]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[11] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[11]_i_1_n_0 ),
        .Q(a_reg[11]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[12] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[12]_i_1_n_0 ),
        .Q(a_reg[12]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[13] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[13]_i_1_n_0 ),
        .Q(a_reg[13]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[14] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[14]_i_1_n_0 ),
        .Q(a_reg[14]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[15] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[15]_i_1_n_0 ),
        .Q(a_reg[15]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[16] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[16]_i_1_n_0 ),
        .Q(a_reg[16]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[17] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[17]_i_1_n_0 ),
        .Q(a_reg[17]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[18] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[18]_i_1_n_0 ),
        .Q(a_reg[18]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[19] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[19]_i_1_n_0 ),
        .Q(a_reg[19]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[1] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[1]_i_1_n_0 ),
        .Q(a_reg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[20] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[20]_i_1_n_0 ),
        .Q(a_reg[20]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[21] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[21]_i_1_n_0 ),
        .Q(a_reg[21]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[22] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[22]_i_1_n_0 ),
        .Q(a_reg[22]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[23] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[23]_i_1_n_0 ),
        .Q(a_reg[23]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[24] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[24]_i_1_n_0 ),
        .Q(a_reg[24]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[25] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[25]_i_1_n_0 ),
        .Q(a_reg[25]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[26] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[26]_i_1_n_0 ),
        .Q(a_reg[26]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[27] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[27]_i_1_n_0 ),
        .Q(a_reg[27]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[28] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[28]_i_1_n_0 ),
        .Q(a_reg[28]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[29] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[29]_i_1_n_0 ),
        .Q(a_reg[29]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[2] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[2]_i_1_n_0 ),
        .Q(a_reg[2]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[30] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[30]_i_1_n_0 ),
        .Q(a_reg[30]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[31] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[31]_i_1_n_0 ),
        .Q(a_reg[31]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[32] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[32]_i_1_n_0 ),
        .Q(a_reg[32]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[33] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[33]_i_1_n_0 ),
        .Q(a_reg[33]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[34] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[34]_i_1_n_0 ),
        .Q(a_reg[34]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[35] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[35]_i_1_n_0 ),
        .Q(a_reg[35]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[36] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[36]_i_1_n_0 ),
        .Q(a_reg[36]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[37] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[37]_i_1_n_0 ),
        .Q(a_reg[37]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[38] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[38]_i_1_n_0 ),
        .Q(a_reg[38]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[39] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[39]_i_1_n_0 ),
        .Q(a_reg[39]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[3] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[3]_i_1_n_0 ),
        .Q(a_reg[3]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[40] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[40]_i_1_n_0 ),
        .Q(a_reg[40]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[41] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[41]_i_1_n_0 ),
        .Q(a_reg[41]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[42] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[42]_i_1_n_0 ),
        .Q(a_reg[42]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[43] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[43]_i_1_n_0 ),
        .Q(a_reg[43]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[44] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[44]_i_1_n_0 ),
        .Q(a_reg[44]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[45] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[45]_i_1_n_0 ),
        .Q(a_reg[45]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[46] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[46]_i_1_n_0 ),
        .Q(a_reg[46]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[47] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[47]_i_1_n_0 ),
        .Q(a_reg[47]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[48] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[48]_i_1_n_0 ),
        .Q(a_reg[48]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[49] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[49]_i_1_n_0 ),
        .Q(a_reg[49]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[4] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[4]_i_1_n_0 ),
        .Q(a_reg[4]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[50] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[50]_i_1_n_0 ),
        .Q(a_reg[50]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[51] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[51]_i_1_n_0 ),
        .Q(a_reg[51]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[5] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[5]_i_1_n_0 ),
        .Q(a_reg[5]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[6] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[6]_i_1_n_0 ),
        .Q(a_reg[6]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[7] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[7]_i_1_n_0 ),
        .Q(a_reg[7]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[8] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[8]_i_1_n_0 ),
        .Q(a_reg[8]));
  FDCE #(
    .INIT(1'b0)) 
    \a_reg_reg[9] 
       (.C(clock_IBUF_BUFG),
        .CE(a_next),
        .CLR(reset_IBUF),
        .D(\b_reg[9]_i_1_n_0 ),
        .Q(a_reg[9]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \b_reg[0]_i_1 
       (.I0(in7[0]),
        .I1(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .O(b_next__0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[10]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[10]),
        .O(\b_reg[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[11]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[11]),
        .O(\b_reg[11]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[11]_i_3 
       (.I0(a_reg[11]),
        .I1(b_reg[11]),
        .O(\b_reg[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[11]_i_4 
       (.I0(a_reg[10]),
        .I1(b_reg[10]),
        .O(\b_reg[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[11]_i_5 
       (.I0(a_reg[9]),
        .I1(b_reg[9]),
        .O(\b_reg[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[11]_i_6 
       (.I0(a_reg[8]),
        .I1(b_reg[8]),
        .O(\b_reg[11]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[12]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[12]),
        .O(\b_reg[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[13]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[13]),
        .O(\b_reg[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[14]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[14]),
        .O(\b_reg[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[15]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[15]),
        .O(\b_reg[15]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[15]_i_3 
       (.I0(a_reg[15]),
        .I1(b_reg[15]),
        .O(\b_reg[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[15]_i_4 
       (.I0(a_reg[14]),
        .I1(b_reg[14]),
        .O(\b_reg[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[15]_i_5 
       (.I0(a_reg[13]),
        .I1(b_reg[13]),
        .O(\b_reg[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[15]_i_6 
       (.I0(a_reg[12]),
        .I1(b_reg[12]),
        .O(\b_reg[15]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[16]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[16]),
        .O(\b_reg[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[17]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[17]),
        .O(\b_reg[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[18]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[18]),
        .O(\b_reg[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[19]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[19]),
        .O(\b_reg[19]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[19]_i_3 
       (.I0(a_reg[19]),
        .I1(b_reg[19]),
        .O(\b_reg[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[19]_i_4 
       (.I0(a_reg[18]),
        .I1(b_reg[18]),
        .O(\b_reg[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[19]_i_5 
       (.I0(a_reg[17]),
        .I1(b_reg[17]),
        .O(\b_reg[19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[19]_i_6 
       (.I0(a_reg[16]),
        .I1(b_reg[16]),
        .O(\b_reg[19]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[1]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[1]),
        .O(\b_reg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[20]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[20]),
        .O(\b_reg[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[21]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[21]),
        .O(\b_reg[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[22]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[22]),
        .O(\b_reg[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[23]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[23]),
        .O(\b_reg[23]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[23]_i_3 
       (.I0(a_reg[23]),
        .I1(b_reg[23]),
        .O(\b_reg[23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[23]_i_4 
       (.I0(a_reg[22]),
        .I1(b_reg[22]),
        .O(\b_reg[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[23]_i_5 
       (.I0(a_reg[21]),
        .I1(b_reg[21]),
        .O(\b_reg[23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[23]_i_6 
       (.I0(a_reg[20]),
        .I1(b_reg[20]),
        .O(\b_reg[23]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[24]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[24]),
        .O(\b_reg[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[25]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[25]),
        .O(\b_reg[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[26]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[26]),
        .O(\b_reg[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[27]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[27]),
        .O(\b_reg[27]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[27]_i_3 
       (.I0(a_reg[27]),
        .I1(b_reg[27]),
        .O(\b_reg[27]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[27]_i_4 
       (.I0(a_reg[26]),
        .I1(b_reg[26]),
        .O(\b_reg[27]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[27]_i_5 
       (.I0(a_reg[25]),
        .I1(b_reg[25]),
        .O(\b_reg[27]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[27]_i_6 
       (.I0(a_reg[24]),
        .I1(b_reg[24]),
        .O(\b_reg[27]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[28]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[28]),
        .O(\b_reg[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[29]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[29]),
        .O(\b_reg[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[2]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[2]),
        .O(\b_reg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[30]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[30]),
        .O(\b_reg[30]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[31]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[31]),
        .O(\b_reg[31]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[31]_i_3 
       (.I0(a_reg[31]),
        .I1(b_reg[31]),
        .O(\b_reg[31]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[31]_i_4 
       (.I0(a_reg[30]),
        .I1(b_reg[30]),
        .O(\b_reg[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[31]_i_5 
       (.I0(a_reg[29]),
        .I1(b_reg[29]),
        .O(\b_reg[31]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[31]_i_6 
       (.I0(a_reg[28]),
        .I1(b_reg[28]),
        .O(\b_reg[31]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[32]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[32]),
        .O(\b_reg[32]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[33]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[33]),
        .O(\b_reg[33]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[34]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[34]),
        .O(\b_reg[34]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[35]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[35]),
        .O(\b_reg[35]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[35]_i_3 
       (.I0(a_reg[35]),
        .I1(b_reg[35]),
        .O(\b_reg[35]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[35]_i_4 
       (.I0(a_reg[34]),
        .I1(b_reg[34]),
        .O(\b_reg[35]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[35]_i_5 
       (.I0(a_reg[33]),
        .I1(b_reg[33]),
        .O(\b_reg[35]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[35]_i_6 
       (.I0(a_reg[32]),
        .I1(b_reg[32]),
        .O(\b_reg[35]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[36]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[36]),
        .O(\b_reg[36]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[37]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[37]),
        .O(\b_reg[37]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[38]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[38]),
        .O(\b_reg[38]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[39]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[39]),
        .O(\b_reg[39]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[39]_i_3 
       (.I0(a_reg[39]),
        .I1(b_reg[39]),
        .O(\b_reg[39]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[39]_i_4 
       (.I0(a_reg[38]),
        .I1(b_reg[38]),
        .O(\b_reg[39]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[39]_i_5 
       (.I0(a_reg[37]),
        .I1(b_reg[37]),
        .O(\b_reg[39]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[39]_i_6 
       (.I0(a_reg[36]),
        .I1(b_reg[36]),
        .O(\b_reg[39]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[3]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[3]),
        .O(\b_reg[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[3]_i_3 
       (.I0(a_reg[3]),
        .I1(b_reg[3]),
        .O(\b_reg[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[3]_i_4 
       (.I0(a_reg[2]),
        .I1(b_reg[2]),
        .O(\b_reg[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[3]_i_5 
       (.I0(a_reg[1]),
        .I1(b_reg[1]),
        .O(\b_reg[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[3]_i_6 
       (.I0(a_reg[0]),
        .I1(b_reg[0]),
        .O(\b_reg[3]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[40]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[40]),
        .O(\b_reg[40]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[41]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[41]),
        .O(\b_reg[41]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[42]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[42]),
        .O(\b_reg[42]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[43]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[43]),
        .O(\b_reg[43]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[43]_i_3 
       (.I0(a_reg[43]),
        .I1(b_reg[43]),
        .O(\b_reg[43]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[43]_i_4 
       (.I0(a_reg[42]),
        .I1(b_reg[42]),
        .O(\b_reg[43]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[43]_i_5 
       (.I0(a_reg[41]),
        .I1(b_reg[41]),
        .O(\b_reg[43]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[43]_i_6 
       (.I0(a_reg[40]),
        .I1(b_reg[40]),
        .O(\b_reg[43]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[44]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[44]),
        .O(\b_reg[44]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[45]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[45]),
        .O(\b_reg[45]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[46]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[46]),
        .O(\b_reg[46]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[47]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[47]),
        .O(\b_reg[47]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[47]_i_3 
       (.I0(a_reg[47]),
        .I1(b_reg[47]),
        .O(\b_reg[47]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[47]_i_4 
       (.I0(a_reg[46]),
        .I1(b_reg[46]),
        .O(\b_reg[47]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[47]_i_5 
       (.I0(a_reg[45]),
        .I1(b_reg[45]),
        .O(\b_reg[47]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[47]_i_6 
       (.I0(a_reg[44]),
        .I1(b_reg[44]),
        .O(\b_reg[47]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[48]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[48]),
        .O(\b_reg[48]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[49]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[49]),
        .O(\b_reg[49]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[4]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[4]),
        .O(\b_reg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[50]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[50]),
        .O(\b_reg[50]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[51]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[51]),
        .O(\b_reg[51]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[51]_i_3 
       (.I0(a_reg[51]),
        .I1(b_reg[51]),
        .O(\b_reg[51]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[51]_i_4 
       (.I0(a_reg[50]),
        .I1(b_reg[50]),
        .O(\b_reg[51]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[51]_i_5 
       (.I0(a_reg[49]),
        .I1(b_reg[49]),
        .O(\b_reg[51]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[51]_i_6 
       (.I0(a_reg[48]),
        .I1(b_reg[48]),
        .O(\b_reg[51]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[5]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[5]),
        .O(\b_reg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[6]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[6]),
        .O(\b_reg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[7]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[7]),
        .O(\b_reg[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[7]_i_3 
       (.I0(a_reg[7]),
        .I1(b_reg[7]),
        .O(\b_reg[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[7]_i_4 
       (.I0(a_reg[6]),
        .I1(b_reg[6]),
        .O(\b_reg[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[7]_i_5 
       (.I0(a_reg[5]),
        .I1(b_reg[5]),
        .O(\b_reg[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \b_reg[7]_i_6 
       (.I0(a_reg[4]),
        .I1(b_reg[4]),
        .O(\b_reg[7]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[8]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[8]),
        .O(\b_reg[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \b_reg[9]_i_1 
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(in7[9]),
        .O(\b_reg[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[0] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(b_next__0),
        .Q(b_reg[0]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[10] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[10]_i_1_n_0 ),
        .Q(b_reg[10]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[11] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[11]_i_1_n_0 ),
        .Q(b_reg[11]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[11]_i_2 
       (.CI(\b_reg_reg[7]_i_2_n_0 ),
        .CO({\b_reg_reg[11]_i_2_n_0 ,\NLW_b_reg_reg[11]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[11:8]),
        .O(in7[11:8]),
        .S({\b_reg[11]_i_3_n_0 ,\b_reg[11]_i_4_n_0 ,\b_reg[11]_i_5_n_0 ,\b_reg[11]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[12] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[12]_i_1_n_0 ),
        .Q(b_reg[12]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[13] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[13]_i_1_n_0 ),
        .Q(b_reg[13]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[14] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[14]_i_1_n_0 ),
        .Q(b_reg[14]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[15] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[15]_i_1_n_0 ),
        .Q(b_reg[15]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[15]_i_2 
       (.CI(\b_reg_reg[11]_i_2_n_0 ),
        .CO({\b_reg_reg[15]_i_2_n_0 ,\NLW_b_reg_reg[15]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[15:12]),
        .O(in7[15:12]),
        .S({\b_reg[15]_i_3_n_0 ,\b_reg[15]_i_4_n_0 ,\b_reg[15]_i_5_n_0 ,\b_reg[15]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[16] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[16]_i_1_n_0 ),
        .Q(b_reg[16]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[17] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[17]_i_1_n_0 ),
        .Q(b_reg[17]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[18] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[18]_i_1_n_0 ),
        .Q(b_reg[18]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[19] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[19]_i_1_n_0 ),
        .Q(b_reg[19]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[19]_i_2 
       (.CI(\b_reg_reg[15]_i_2_n_0 ),
        .CO({\b_reg_reg[19]_i_2_n_0 ,\NLW_b_reg_reg[19]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[19:16]),
        .O(in7[19:16]),
        .S({\b_reg[19]_i_3_n_0 ,\b_reg[19]_i_4_n_0 ,\b_reg[19]_i_5_n_0 ,\b_reg[19]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[1] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[1]_i_1_n_0 ),
        .Q(b_reg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[20] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[20]_i_1_n_0 ),
        .Q(b_reg[20]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[21] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[21]_i_1_n_0 ),
        .Q(b_reg[21]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[22] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[22]_i_1_n_0 ),
        .Q(b_reg[22]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[23] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[23]_i_1_n_0 ),
        .Q(b_reg[23]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[23]_i_2 
       (.CI(\b_reg_reg[19]_i_2_n_0 ),
        .CO({\b_reg_reg[23]_i_2_n_0 ,\NLW_b_reg_reg[23]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[23:20]),
        .O(in7[23:20]),
        .S({\b_reg[23]_i_3_n_0 ,\b_reg[23]_i_4_n_0 ,\b_reg[23]_i_5_n_0 ,\b_reg[23]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[24] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[24]_i_1_n_0 ),
        .Q(b_reg[24]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[25] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[25]_i_1_n_0 ),
        .Q(b_reg[25]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[26] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[26]_i_1_n_0 ),
        .Q(b_reg[26]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[27] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[27]_i_1_n_0 ),
        .Q(b_reg[27]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[27]_i_2 
       (.CI(\b_reg_reg[23]_i_2_n_0 ),
        .CO({\b_reg_reg[27]_i_2_n_0 ,\NLW_b_reg_reg[27]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[27:24]),
        .O(in7[27:24]),
        .S({\b_reg[27]_i_3_n_0 ,\b_reg[27]_i_4_n_0 ,\b_reg[27]_i_5_n_0 ,\b_reg[27]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[28] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[28]_i_1_n_0 ),
        .Q(b_reg[28]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[29] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[29]_i_1_n_0 ),
        .Q(b_reg[29]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[2] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[2]_i_1_n_0 ),
        .Q(b_reg[2]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[30] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[30]_i_1_n_0 ),
        .Q(b_reg[30]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[31] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[31]_i_1_n_0 ),
        .Q(b_reg[31]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[31]_i_2 
       (.CI(\b_reg_reg[27]_i_2_n_0 ),
        .CO({\b_reg_reg[31]_i_2_n_0 ,\NLW_b_reg_reg[31]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[31:28]),
        .O(in7[31:28]),
        .S({\b_reg[31]_i_3_n_0 ,\b_reg[31]_i_4_n_0 ,\b_reg[31]_i_5_n_0 ,\b_reg[31]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[32] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[32]_i_1_n_0 ),
        .Q(b_reg[32]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[33] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[33]_i_1_n_0 ),
        .Q(b_reg[33]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[34] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[34]_i_1_n_0 ),
        .Q(b_reg[34]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[35] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[35]_i_1_n_0 ),
        .Q(b_reg[35]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[35]_i_2 
       (.CI(\b_reg_reg[31]_i_2_n_0 ),
        .CO({\b_reg_reg[35]_i_2_n_0 ,\NLW_b_reg_reg[35]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[35:32]),
        .O(in7[35:32]),
        .S({\b_reg[35]_i_3_n_0 ,\b_reg[35]_i_4_n_0 ,\b_reg[35]_i_5_n_0 ,\b_reg[35]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[36] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[36]_i_1_n_0 ),
        .Q(b_reg[36]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[37] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[37]_i_1_n_0 ),
        .Q(b_reg[37]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[38] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[38]_i_1_n_0 ),
        .Q(b_reg[38]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[39] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[39]_i_1_n_0 ),
        .Q(b_reg[39]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[39]_i_2 
       (.CI(\b_reg_reg[35]_i_2_n_0 ),
        .CO({\b_reg_reg[39]_i_2_n_0 ,\NLW_b_reg_reg[39]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[39:36]),
        .O(in7[39:36]),
        .S({\b_reg[39]_i_3_n_0 ,\b_reg[39]_i_4_n_0 ,\b_reg[39]_i_5_n_0 ,\b_reg[39]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[3] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[3]_i_1_n_0 ),
        .Q(b_reg[3]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\b_reg_reg[3]_i_2_n_0 ,\NLW_b_reg_reg[3]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[3:0]),
        .O(in7[3:0]),
        .S({\b_reg[3]_i_3_n_0 ,\b_reg[3]_i_4_n_0 ,\b_reg[3]_i_5_n_0 ,\b_reg[3]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[40] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[40]_i_1_n_0 ),
        .Q(b_reg[40]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[41] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[41]_i_1_n_0 ),
        .Q(b_reg[41]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[42] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[42]_i_1_n_0 ),
        .Q(b_reg[42]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[43] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[43]_i_1_n_0 ),
        .Q(b_reg[43]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[43]_i_2 
       (.CI(\b_reg_reg[39]_i_2_n_0 ),
        .CO({\b_reg_reg[43]_i_2_n_0 ,\NLW_b_reg_reg[43]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[43:40]),
        .O(in7[43:40]),
        .S({\b_reg[43]_i_3_n_0 ,\b_reg[43]_i_4_n_0 ,\b_reg[43]_i_5_n_0 ,\b_reg[43]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[44] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[44]_i_1_n_0 ),
        .Q(b_reg[44]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[45] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[45]_i_1_n_0 ),
        .Q(b_reg[45]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[46] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[46]_i_1_n_0 ),
        .Q(b_reg[46]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[47] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[47]_i_1_n_0 ),
        .Q(b_reg[47]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[47]_i_2 
       (.CI(\b_reg_reg[43]_i_2_n_0 ),
        .CO({\b_reg_reg[47]_i_2_n_0 ,\NLW_b_reg_reg[47]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[47:44]),
        .O(in7[47:44]),
        .S({\b_reg[47]_i_3_n_0 ,\b_reg[47]_i_4_n_0 ,\b_reg[47]_i_5_n_0 ,\b_reg[47]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[48] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[48]_i_1_n_0 ),
        .Q(b_reg[48]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[49] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[49]_i_1_n_0 ),
        .Q(b_reg[49]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[4] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[4]_i_1_n_0 ),
        .Q(b_reg[4]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[50] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[50]_i_1_n_0 ),
        .Q(b_reg[50]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[51] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[51]_i_1_n_0 ),
        .Q(b_reg[51]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[51]_i_2 
       (.CI(\b_reg_reg[47]_i_2_n_0 ),
        .CO(\NLW_b_reg_reg[51]_i_2_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,a_reg[50:48]}),
        .O(in7[51:48]),
        .S({\b_reg[51]_i_3_n_0 ,\b_reg[51]_i_4_n_0 ,\b_reg[51]_i_5_n_0 ,\b_reg[51]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[5] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[5]_i_1_n_0 ),
        .Q(b_reg[5]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[6] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[6]_i_1_n_0 ),
        .Q(b_reg[6]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[7] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[7]_i_1_n_0 ),
        .Q(b_reg[7]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  CARRY4 \b_reg_reg[7]_i_2 
       (.CI(\b_reg_reg[3]_i_2_n_0 ),
        .CO({\b_reg_reg[7]_i_2_n_0 ,\NLW_b_reg_reg[7]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(a_reg[7:4]),
        .O(in7[7:4]),
        .S({\b_reg[7]_i_3_n_0 ,\b_reg[7]_i_4_n_0 ,\b_reg[7]_i_5_n_0 ,\b_reg[7]_i_6_n_0 }));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[8] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[8]_i_1_n_0 ),
        .Q(b_reg[8]));
  FDCE #(
    .INIT(1'b0)) 
    \b_reg_reg[9] 
       (.C(clock_IBUF_BUFG),
        .CE(b_next),
        .CLR(reset_IBUF),
        .D(\b_reg[9]_i_1_n_0 ),
        .Q(b_reg[9]));
  BUFG clock_IBUF_BUFG_inst
       (.I(clock_IBUF),
        .O(clock_IBUF_BUFG));
  IBUF clock_IBUF_inst
       (.I(clock),
        .O(clock_IBUF));
  IBUF \n_IBUF[0]_inst 
       (.I(n[0]),
        .O(n_IBUF[0]));
  IBUF \n_IBUF[1]_inst 
       (.I(n[1]),
        .O(n_IBUF[1]));
  IBUF \n_IBUF[2]_inst 
       (.I(n[2]),
        .O(n_IBUF[2]));
  IBUF \n_IBUF[3]_inst 
       (.I(n[3]),
        .O(n_IBUF[3]));
  IBUF \n_IBUF[4]_inst 
       (.I(n[4]),
        .O(n_IBUF[4]));
  IBUF \n_IBUF[5]_inst 
       (.I(n[5]),
        .O(n_IBUF[5]));
  LUT6 #(
    .INIT(64'h2222F0FF7777F000)) 
    \n_reg[0]_C_i_1 
       (.I0(\n_reg_reg[0]_LDC_n_0 ),
        .I1(\n_reg_reg[0]_P_n_0 ),
        .I2(n_IBUF[0]),
        .I3(b_next),
        .I4(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I5(\n_reg_reg[0]_C_n_0 ),
        .O(\n_reg[0]_C_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h1DFF1D00)) 
    \n_reg[0]_P_i_1 
       (.I0(\n_reg_reg[0]_C_n_0 ),
        .I1(\n_reg_reg[0]_LDC_n_0 ),
        .I2(\n_reg_reg[0]_P_n_0 ),
        .I3(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I4(n_IBUF[0]),
        .O(\n_reg[0]_P_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hC3C3AAFFC3C3AA00)) 
    \n_reg[1]_C_i_1 
       (.I0(n_IBUF[1]),
        .I1(n_reg[1]),
        .I2(n_reg[0]),
        .I3(b_next),
        .I4(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I5(\n_reg_reg[1]_C_n_0 ),
        .O(\n_reg[1]_C_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFC0CAAAA03F3AAAA)) 
    \n_reg[1]_P_i_1 
       (.I0(n_IBUF[1]),
        .I1(\n_reg_reg[1]_C_n_0 ),
        .I2(\n_reg_reg[1]_LDC_n_0 ),
        .I3(\n_reg_reg[1]_P_n_0 ),
        .I4(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I5(n_reg[0]),
        .O(\n_reg[1]_P_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hC3C3AAFFC3C3AA00)) 
    \n_reg[2]_C_i_1 
       (.I0(n_IBUF[2]),
        .I1(\n_reg[4]_P_i_2_n_0 ),
        .I2(n_reg[2]),
        .I3(b_next),
        .I4(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I5(\n_reg_reg[2]_C_n_0 ),
        .O(\n_reg[2]_C_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCCC333C3AAAAAAAA)) 
    \n_reg[2]_P_i_1 
       (.I0(n_IBUF[2]),
        .I1(\n_reg[4]_P_i_2_n_0 ),
        .I2(\n_reg_reg[2]_C_n_0 ),
        .I3(\n_reg_reg[2]_LDC_n_0 ),
        .I4(\n_reg_reg[2]_P_n_0 ),
        .I5(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .O(\n_reg[2]_P_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hABA8)) 
    \n_reg[3]_C_i_1 
       (.I0(\n_reg[3]_P_i_1_n_0 ),
        .I1(b_next),
        .I2(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I3(\n_reg_reg[3]_C_n_0 ),
        .O(\n_reg[3]_C_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFCAA03AA)) 
    \n_reg[3]_P_i_1 
       (.I0(n_IBUF[3]),
        .I1(\n_reg[4]_P_i_2_n_0 ),
        .I2(n_reg[2]),
        .I3(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I4(n_reg[3]),
        .O(\n_reg[3]_P_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \n_reg[3]_P_i_2 
       (.I0(\n_reg_reg[2]_P_n_0 ),
        .I1(\n_reg_reg[2]_LDC_n_0 ),
        .I2(\n_reg_reg[2]_C_n_0 ),
        .O(n_reg[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    \n_reg[3]_P_i_3 
       (.I0(\n_reg_reg[3]_P_n_0 ),
        .I1(\n_reg_reg[3]_LDC_n_0 ),
        .I2(\n_reg_reg[3]_C_n_0 ),
        .O(n_reg[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hABA8)) 
    \n_reg[4]_C_i_1 
       (.I0(\n_reg[4]_P_i_1_n_0 ),
        .I1(b_next),
        .I2(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I3(\n_reg_reg[4]_C_n_0 ),
        .O(\n_reg[4]_C_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hF0C3AAAA)) 
    \n_reg[4]_P_i_1 
       (.I0(n_IBUF[4]),
        .I1(\n_reg[4]_P_i_2_n_0 ),
        .I2(n_reg[4]),
        .I3(\n_reg[4]_P_i_4_n_0 ),
        .I4(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .O(\n_reg[4]_P_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFE2E2E2FFE2)) 
    \n_reg[4]_P_i_2 
       (.I0(\n_reg_reg[0]_C_n_0 ),
        .I1(\n_reg_reg[0]_LDC_n_0 ),
        .I2(\n_reg_reg[0]_P_n_0 ),
        .I3(\n_reg_reg[1]_C_n_0 ),
        .I4(\n_reg_reg[1]_LDC_n_0 ),
        .I5(\n_reg_reg[1]_P_n_0 ),
        .O(\n_reg[4]_P_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \n_reg[4]_P_i_3 
       (.I0(\n_reg_reg[4]_P_n_0 ),
        .I1(\n_reg_reg[4]_LDC_n_0 ),
        .I2(\n_reg_reg[4]_C_n_0 ),
        .O(n_reg[4]));
  LUT6 #(
    .INIT(64'hFFFFFFE2E2E2FFE2)) 
    \n_reg[4]_P_i_4 
       (.I0(\n_reg_reg[2]_C_n_0 ),
        .I1(\n_reg_reg[2]_LDC_n_0 ),
        .I2(\n_reg_reg[2]_P_n_0 ),
        .I3(\n_reg_reg[3]_C_n_0 ),
        .I4(\n_reg_reg[3]_LDC_n_0 ),
        .I5(\n_reg_reg[3]_P_n_0 ),
        .O(\n_reg[4]_P_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hABABAAFFABABAA00)) 
    \n_reg[5]_C_i_1 
       (.I0(\n_reg[5]_C_i_2_n_0 ),
        .I1(\n_reg[5]_C_i_3_n_0 ),
        .I2(n_reg[0]),
        .I3(b_next),
        .I4(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I5(\n_reg_reg[5]_C_n_0 ),
        .O(\n_reg[5]_C_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFE00FFFFFE000000)) 
    \n_reg[5]_C_i_2 
       (.I0(\n_reg[4]_P_i_2_n_0 ),
        .I1(n_reg[4]),
        .I2(\n_reg[4]_P_i_4_n_0 ),
        .I3(n_reg[5]),
        .I4(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I5(n_IBUF[5]),
        .O(\n_reg[5]_C_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEEEFE)) 
    \n_reg[5]_C_i_3 
       (.I0(n_reg[5]),
        .I1(\n_reg[4]_P_i_4_n_0 ),
        .I2(\n_reg_reg[4]_C_n_0 ),
        .I3(\n_reg_reg[4]_LDC_n_0 ),
        .I4(\n_reg_reg[4]_P_n_0 ),
        .I5(n_reg[1]),
        .O(\n_reg[5]_C_i_3_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \n_reg[5]_P_i_1 
       (.I0(b_next),
        .I1(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .O(n_next));
  LUT6 #(
    .INIT(64'hCCCCAAAACCC3AAAA)) 
    \n_reg[5]_P_i_2 
       (.I0(n_IBUF[5]),
        .I1(n_reg[5]),
        .I2(\n_reg[5]_P_i_4_n_0 ),
        .I3(n_reg[1]),
        .I4(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I5(n_reg[0]),
        .O(\n_reg[5]_P_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \n_reg[5]_P_i_3 
       (.I0(\n_reg_reg[5]_P_n_0 ),
        .I1(\n_reg_reg[5]_LDC_n_0 ),
        .I2(\n_reg_reg[5]_C_n_0 ),
        .O(n_reg[5]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hFEAE)) 
    \n_reg[5]_P_i_4 
       (.I0(\n_reg[4]_P_i_4_n_0 ),
        .I1(\n_reg_reg[4]_C_n_0 ),
        .I2(\n_reg_reg[4]_LDC_n_0 ),
        .I3(\n_reg_reg[4]_P_n_0 ),
        .O(\n_reg[5]_P_i_4_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[0]_C 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .CLR(\n_reg_reg[0]_LDC_i_2_n_0 ),
        .D(\n_reg[0]_C_i_1_n_0 ),
        .Q(\n_reg_reg[0]_C_n_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  LDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[0]_LDC 
       (.CLR(\n_reg_reg[0]_LDC_i_2_n_0 ),
        .D(1'b1),
        .G(\n_reg_reg[0]_LDC_i_1_n_0 ),
        .GE(1'b1),
        .Q(\n_reg_reg[0]_LDC_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \n_reg_reg[0]_LDC_i_1 
       (.I0(n_IBUF[0]),
        .I1(reset_IBUF),
        .O(\n_reg_reg[0]_LDC_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \n_reg_reg[0]_LDC_i_2 
       (.I0(reset_IBUF),
        .I1(n_IBUF[0]),
        .O(\n_reg_reg[0]_LDC_i_2_n_0 ));
  FDPE #(
    .INIT(1'b1)) 
    \n_reg_reg[0]_P 
       (.C(clock_IBUF_BUFG),
        .CE(n_next),
        .D(\n_reg[0]_P_i_1_n_0 ),
        .PRE(\n_reg_reg[0]_LDC_i_1_n_0 ),
        .Q(\n_reg_reg[0]_P_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[1]_C 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .CLR(\n_reg_reg[1]_LDC_i_2_n_0 ),
        .D(\n_reg[1]_C_i_1_n_0 ),
        .Q(\n_reg_reg[1]_C_n_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  LDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[1]_LDC 
       (.CLR(\n_reg_reg[1]_LDC_i_2_n_0 ),
        .D(1'b1),
        .G(\n_reg_reg[1]_LDC_i_1_n_0 ),
        .GE(1'b1),
        .Q(\n_reg_reg[1]_LDC_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \n_reg_reg[1]_LDC_i_1 
       (.I0(n_IBUF[1]),
        .I1(reset_IBUF),
        .O(\n_reg_reg[1]_LDC_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \n_reg_reg[1]_LDC_i_2 
       (.I0(reset_IBUF),
        .I1(n_IBUF[1]),
        .O(\n_reg_reg[1]_LDC_i_2_n_0 ));
  FDPE #(
    .INIT(1'b1)) 
    \n_reg_reg[1]_P 
       (.C(clock_IBUF_BUFG),
        .CE(n_next),
        .D(\n_reg[1]_P_i_1_n_0 ),
        .PRE(\n_reg_reg[1]_LDC_i_1_n_0 ),
        .Q(\n_reg_reg[1]_P_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[2]_C 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .CLR(\n_reg_reg[2]_LDC_i_2_n_0 ),
        .D(\n_reg[2]_C_i_1_n_0 ),
        .Q(\n_reg_reg[2]_C_n_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  LDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[2]_LDC 
       (.CLR(\n_reg_reg[2]_LDC_i_2_n_0 ),
        .D(1'b1),
        .G(\n_reg_reg[2]_LDC_i_1_n_0 ),
        .GE(1'b1),
        .Q(\n_reg_reg[2]_LDC_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \n_reg_reg[2]_LDC_i_1 
       (.I0(n_IBUF[2]),
        .I1(reset_IBUF),
        .O(\n_reg_reg[2]_LDC_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \n_reg_reg[2]_LDC_i_2 
       (.I0(reset_IBUF),
        .I1(n_IBUF[2]),
        .O(\n_reg_reg[2]_LDC_i_2_n_0 ));
  FDPE #(
    .INIT(1'b1)) 
    \n_reg_reg[2]_P 
       (.C(clock_IBUF_BUFG),
        .CE(n_next),
        .D(\n_reg[2]_P_i_1_n_0 ),
        .PRE(\n_reg_reg[2]_LDC_i_1_n_0 ),
        .Q(\n_reg_reg[2]_P_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[3]_C 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .CLR(\n_reg_reg[3]_LDC_i_2_n_0 ),
        .D(\n_reg[3]_C_i_1_n_0 ),
        .Q(\n_reg_reg[3]_C_n_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  LDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[3]_LDC 
       (.CLR(\n_reg_reg[3]_LDC_i_2_n_0 ),
        .D(1'b1),
        .G(\n_reg_reg[3]_LDC_i_1_n_0 ),
        .GE(1'b1),
        .Q(\n_reg_reg[3]_LDC_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \n_reg_reg[3]_LDC_i_1 
       (.I0(n_IBUF[3]),
        .I1(reset_IBUF),
        .O(\n_reg_reg[3]_LDC_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \n_reg_reg[3]_LDC_i_2 
       (.I0(reset_IBUF),
        .I1(n_IBUF[3]),
        .O(\n_reg_reg[3]_LDC_i_2_n_0 ));
  FDPE #(
    .INIT(1'b1)) 
    \n_reg_reg[3]_P 
       (.C(clock_IBUF_BUFG),
        .CE(n_next),
        .D(\n_reg[3]_P_i_1_n_0 ),
        .PRE(\n_reg_reg[3]_LDC_i_1_n_0 ),
        .Q(\n_reg_reg[3]_P_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[4]_C 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .CLR(\n_reg_reg[4]_LDC_i_2_n_0 ),
        .D(\n_reg[4]_C_i_1_n_0 ),
        .Q(\n_reg_reg[4]_C_n_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  LDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[4]_LDC 
       (.CLR(\n_reg_reg[4]_LDC_i_2_n_0 ),
        .D(1'b1),
        .G(\n_reg_reg[4]_LDC_i_1_n_0 ),
        .GE(1'b1),
        .Q(\n_reg_reg[4]_LDC_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \n_reg_reg[4]_LDC_i_1 
       (.I0(n_IBUF[4]),
        .I1(reset_IBUF),
        .O(\n_reg_reg[4]_LDC_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \n_reg_reg[4]_LDC_i_2 
       (.I0(reset_IBUF),
        .I1(n_IBUF[4]),
        .O(\n_reg_reg[4]_LDC_i_2_n_0 ));
  FDPE #(
    .INIT(1'b1)) 
    \n_reg_reg[4]_P 
       (.C(clock_IBUF_BUFG),
        .CE(n_next),
        .D(\n_reg[4]_P_i_1_n_0 ),
        .PRE(\n_reg_reg[4]_LDC_i_1_n_0 ),
        .Q(\n_reg_reg[4]_P_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[5]_C 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .CLR(\n_reg_reg[5]_LDC_i_2_n_0 ),
        .D(\n_reg[5]_C_i_1_n_0 ),
        .Q(\n_reg_reg[5]_C_n_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  LDCE #(
    .INIT(1'b0)) 
    \n_reg_reg[5]_LDC 
       (.CLR(\n_reg_reg[5]_LDC_i_2_n_0 ),
        .D(1'b1),
        .G(\n_reg_reg[5]_LDC_i_1_n_0 ),
        .GE(1'b1),
        .Q(\n_reg_reg[5]_LDC_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \n_reg_reg[5]_LDC_i_1 
       (.I0(n_IBUF[5]),
        .I1(reset_IBUF),
        .O(\n_reg_reg[5]_LDC_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \n_reg_reg[5]_LDC_i_2 
       (.I0(reset_IBUF),
        .I1(n_IBUF[5]),
        .O(\n_reg_reg[5]_LDC_i_2_n_0 ));
  FDPE #(
    .INIT(1'b1)) 
    \n_reg_reg[5]_P 
       (.C(clock_IBUF_BUFG),
        .CE(n_next),
        .D(\n_reg[5]_P_i_2_n_0 ),
        .PRE(\n_reg_reg[5]_LDC_i_1_n_0 ),
        .Q(\n_reg_reg[5]_P_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[0]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[0]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[0]),
        .I4(in7[0]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[10]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[10]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[10]),
        .I4(in7[10]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[10]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[11]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[11]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[11]),
        .I4(in7[11]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[11]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[12]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[12]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[12]),
        .I4(in7[12]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[12]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[13]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[13]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[13]),
        .I4(in7[13]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[13]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[14]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[14]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[14]),
        .I4(in7[14]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[14]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[15]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[15]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[15]),
        .I4(in7[15]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[15]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[16]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[16]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[16]),
        .I4(in7[16]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[16]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[17]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[17]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[17]),
        .I4(in7[17]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[17]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[18]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[18]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[18]),
        .I4(in7[18]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[18]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[19]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[19]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[19]),
        .I4(in7[19]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[19]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[1]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[1]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[1]),
        .I4(in7[1]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[1]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[20]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[20]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[20]),
        .I4(in7[20]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[20]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[21]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[21]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[21]),
        .I4(in7[21]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[21]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[22]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[22]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[22]),
        .I4(in7[22]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[22]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[23]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[23]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[23]),
        .I4(in7[23]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[23]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[24]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[24]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[24]),
        .I4(in7[24]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[24]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[25]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[25]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[25]),
        .I4(in7[25]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[25]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[26]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[26]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[26]),
        .I4(in7[26]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[26]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[27]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[27]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[27]),
        .I4(in7[27]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[27]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[28]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[28]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[28]),
        .I4(in7[28]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[28]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[29]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[29]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[29]),
        .I4(in7[29]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[29]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[2]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[2]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[2]),
        .I4(in7[2]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[2]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[30]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[30]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[30]),
        .I4(in7[30]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[30]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[31]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[31]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[31]),
        .I4(in7[31]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[31]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[32]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[32]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[32]),
        .I4(in7[32]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[32]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[33]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[33]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[33]),
        .I4(in7[33]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[33]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[34]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[34]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[34]),
        .I4(in7[34]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[34]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[35]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[35]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[35]),
        .I4(in7[35]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[35]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[36]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[36]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[36]),
        .I4(in7[36]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[36]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[37]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[37]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[37]),
        .I4(in7[37]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[37]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[38]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[38]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[38]),
        .I4(in7[38]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[38]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[39]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[39]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[39]),
        .I4(in7[39]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[39]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[3]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[3]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[3]),
        .I4(in7[3]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[3]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[40]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[40]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[40]),
        .I4(in7[40]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[40]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[41]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[41]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[41]),
        .I4(in7[41]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[41]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[42]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[42]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[42]),
        .I4(in7[42]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[42]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[43]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[43]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[43]),
        .I4(in7[43]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[43]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[44]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[44]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[44]),
        .I4(in7[44]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[44]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[45]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[45]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[45]),
        .I4(in7[45]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[45]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[46]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[46]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[46]),
        .I4(in7[46]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[46]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[47]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[47]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[47]),
        .I4(in7[47]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[47]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[48]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[48]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[48]),
        .I4(in7[48]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[48]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[49]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[49]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[49]),
        .I4(in7[49]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[49]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[4]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[4]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[4]),
        .I4(in7[4]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[4]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[50]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[50]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[50]),
        .I4(in7[50]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[50]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[51]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[51]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[51]),
        .I4(in7[51]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[51]));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \output1_reg[51]_i_2 
       (.I0(n_reg[0]),
        .I1(b_next),
        .I2(n_reg[5]),
        .I3(\n_reg[4]_P_i_4_n_0 ),
        .I4(n_reg[4]),
        .I5(n_reg[1]),
        .O(\output1_reg[51]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \output1_reg[51]_i_3 
       (.I0(b_next),
        .I1(n_reg[5]),
        .I2(\n_reg[4]_P_i_4_n_0 ),
        .I3(n_reg[4]),
        .I4(n_reg[1]),
        .I5(n_reg[0]),
        .O(\output1_reg[51]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \output1_reg[51]_i_4 
       (.I0(n_reg[1]),
        .I1(n_reg[4]),
        .I2(\n_reg[4]_P_i_4_n_0 ),
        .I3(n_reg[5]),
        .I4(b_next),
        .O(\output1_reg[51]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[5]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[5]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[5]),
        .I4(in7[5]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[5]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[6]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[6]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[6]),
        .I4(in7[6]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[6]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[7]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[7]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[7]),
        .I4(in7[7]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[7]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[8]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[8]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[8]),
        .I4(in7[8]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[8]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \output1_reg[9]_i_1 
       (.I0(\output1_reg[51]_i_2_n_0 ),
        .I1(b_reg[9]),
        .I2(\output1_reg[51]_i_3_n_0 ),
        .I3(a_reg[9]),
        .I4(in7[9]),
        .I5(\output1_reg[51]_i_4_n_0 ),
        .O(output1_next0_in[9]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[0] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[0]),
        .Q(result_OBUF[0]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[10] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[10]),
        .Q(result_OBUF[10]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[11] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[11]),
        .Q(result_OBUF[11]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[12] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[12]),
        .Q(result_OBUF[12]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[13] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[13]),
        .Q(result_OBUF[13]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[14] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[14]),
        .Q(result_OBUF[14]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[15] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[15]),
        .Q(result_OBUF[15]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[16] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[16]),
        .Q(result_OBUF[16]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[17] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[17]),
        .Q(result_OBUF[17]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[18] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[18]),
        .Q(result_OBUF[18]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[19] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[19]),
        .Q(result_OBUF[19]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[1] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[1]),
        .Q(result_OBUF[1]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[20] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[20]),
        .Q(result_OBUF[20]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[21] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[21]),
        .Q(result_OBUF[21]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[22] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[22]),
        .Q(result_OBUF[22]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[23] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[23]),
        .Q(result_OBUF[23]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[24] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[24]),
        .Q(result_OBUF[24]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[25] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[25]),
        .Q(result_OBUF[25]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[26] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[26]),
        .Q(result_OBUF[26]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[27] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[27]),
        .Q(result_OBUF[27]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[28] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[28]),
        .Q(result_OBUF[28]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[29] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[29]),
        .Q(result_OBUF[29]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[2] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[2]),
        .Q(result_OBUF[2]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[30] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[30]),
        .Q(result_OBUF[30]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[31] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[31]),
        .Q(result_OBUF[31]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[32] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[32]),
        .Q(result_OBUF[32]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[33] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[33]),
        .Q(result_OBUF[33]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[34] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[34]),
        .Q(result_OBUF[34]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[35] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[35]),
        .Q(result_OBUF[35]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[36] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[36]),
        .Q(result_OBUF[36]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[37] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[37]),
        .Q(result_OBUF[37]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[38] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[38]),
        .Q(result_OBUF[38]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[39] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[39]),
        .Q(result_OBUF[39]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[3] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[3]),
        .Q(result_OBUF[3]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[40] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[40]),
        .Q(result_OBUF[40]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[41] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[41]),
        .Q(result_OBUF[41]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[42] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[42]),
        .Q(result_OBUF[42]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[43] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[43]),
        .Q(result_OBUF[43]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[44] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[44]),
        .Q(result_OBUF[44]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[45] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[45]),
        .Q(result_OBUF[45]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[46] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[46]),
        .Q(result_OBUF[46]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[47] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[47]),
        .Q(result_OBUF[47]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[48] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[48]),
        .Q(result_OBUF[48]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[49] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[49]),
        .Q(result_OBUF[49]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[4] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[4]),
        .Q(result_OBUF[4]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[50] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[50]),
        .Q(result_OBUF[50]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[51] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[51]),
        .Q(result_OBUF[51]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[5] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[5]),
        .Q(result_OBUF[5]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[6] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[6]),
        .Q(result_OBUF[6]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[7] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[7]),
        .Q(result_OBUF[7]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[8] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[8]),
        .Q(result_OBUF[8]));
  FDCE #(
    .INIT(1'b0)) 
    \output1_reg_reg[9] 
       (.C(clock_IBUF_BUFG),
        .CE(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .CLR(reset_IBUF),
        .D(output1_next0_in[9]),
        .Q(result_OBUF[9]));
  OBUF ready_OBUF_inst
       (.I(ready_OBUF),
        .O(ready));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h01)) 
    ready_OBUF_inst_i_1
       (.I0(\FSM_sequential_state_reg_reg_n_0_[1] ),
        .I1(b_next),
        .I2(start_reg),
        .O(ready_OBUF));
  IBUF reset_IBUF_inst
       (.I(reset),
        .O(reset_IBUF));
  OBUF \result_OBUF[0]_inst 
       (.I(result_OBUF[0]),
        .O(result[0]));
  OBUF \result_OBUF[10]_inst 
       (.I(result_OBUF[10]),
        .O(result[10]));
  OBUF \result_OBUF[11]_inst 
       (.I(result_OBUF[11]),
        .O(result[11]));
  OBUF \result_OBUF[12]_inst 
       (.I(result_OBUF[12]),
        .O(result[12]));
  OBUF \result_OBUF[13]_inst 
       (.I(result_OBUF[13]),
        .O(result[13]));
  OBUF \result_OBUF[14]_inst 
       (.I(result_OBUF[14]),
        .O(result[14]));
  OBUF \result_OBUF[15]_inst 
       (.I(result_OBUF[15]),
        .O(result[15]));
  OBUF \result_OBUF[16]_inst 
       (.I(result_OBUF[16]),
        .O(result[16]));
  OBUF \result_OBUF[17]_inst 
       (.I(result_OBUF[17]),
        .O(result[17]));
  OBUF \result_OBUF[18]_inst 
       (.I(result_OBUF[18]),
        .O(result[18]));
  OBUF \result_OBUF[19]_inst 
       (.I(result_OBUF[19]),
        .O(result[19]));
  OBUF \result_OBUF[1]_inst 
       (.I(result_OBUF[1]),
        .O(result[1]));
  OBUF \result_OBUF[20]_inst 
       (.I(result_OBUF[20]),
        .O(result[20]));
  OBUF \result_OBUF[21]_inst 
       (.I(result_OBUF[21]),
        .O(result[21]));
  OBUF \result_OBUF[22]_inst 
       (.I(result_OBUF[22]),
        .O(result[22]));
  OBUF \result_OBUF[23]_inst 
       (.I(result_OBUF[23]),
        .O(result[23]));
  OBUF \result_OBUF[24]_inst 
       (.I(result_OBUF[24]),
        .O(result[24]));
  OBUF \result_OBUF[25]_inst 
       (.I(result_OBUF[25]),
        .O(result[25]));
  OBUF \result_OBUF[26]_inst 
       (.I(result_OBUF[26]),
        .O(result[26]));
  OBUF \result_OBUF[27]_inst 
       (.I(result_OBUF[27]),
        .O(result[27]));
  OBUF \result_OBUF[28]_inst 
       (.I(result_OBUF[28]),
        .O(result[28]));
  OBUF \result_OBUF[29]_inst 
       (.I(result_OBUF[29]),
        .O(result[29]));
  OBUF \result_OBUF[2]_inst 
       (.I(result_OBUF[2]),
        .O(result[2]));
  OBUF \result_OBUF[30]_inst 
       (.I(result_OBUF[30]),
        .O(result[30]));
  OBUF \result_OBUF[31]_inst 
       (.I(result_OBUF[31]),
        .O(result[31]));
  OBUF \result_OBUF[32]_inst 
       (.I(result_OBUF[32]),
        .O(result[32]));
  OBUF \result_OBUF[33]_inst 
       (.I(result_OBUF[33]),
        .O(result[33]));
  OBUF \result_OBUF[34]_inst 
       (.I(result_OBUF[34]),
        .O(result[34]));
  OBUF \result_OBUF[35]_inst 
       (.I(result_OBUF[35]),
        .O(result[35]));
  OBUF \result_OBUF[36]_inst 
       (.I(result_OBUF[36]),
        .O(result[36]));
  OBUF \result_OBUF[37]_inst 
       (.I(result_OBUF[37]),
        .O(result[37]));
  OBUF \result_OBUF[38]_inst 
       (.I(result_OBUF[38]),
        .O(result[38]));
  OBUF \result_OBUF[39]_inst 
       (.I(result_OBUF[39]),
        .O(result[39]));
  OBUF \result_OBUF[3]_inst 
       (.I(result_OBUF[3]),
        .O(result[3]));
  OBUF \result_OBUF[40]_inst 
       (.I(result_OBUF[40]),
        .O(result[40]));
  OBUF \result_OBUF[41]_inst 
       (.I(result_OBUF[41]),
        .O(result[41]));
  OBUF \result_OBUF[42]_inst 
       (.I(result_OBUF[42]),
        .O(result[42]));
  OBUF \result_OBUF[43]_inst 
       (.I(result_OBUF[43]),
        .O(result[43]));
  OBUF \result_OBUF[44]_inst 
       (.I(result_OBUF[44]),
        .O(result[44]));
  OBUF \result_OBUF[45]_inst 
       (.I(result_OBUF[45]),
        .O(result[45]));
  OBUF \result_OBUF[46]_inst 
       (.I(result_OBUF[46]),
        .O(result[46]));
  OBUF \result_OBUF[47]_inst 
       (.I(result_OBUF[47]),
        .O(result[47]));
  OBUF \result_OBUF[48]_inst 
       (.I(result_OBUF[48]),
        .O(result[48]));
  OBUF \result_OBUF[49]_inst 
       (.I(result_OBUF[49]),
        .O(result[49]));
  OBUF \result_OBUF[4]_inst 
       (.I(result_OBUF[4]),
        .O(result[4]));
  OBUF \result_OBUF[50]_inst 
       (.I(result_OBUF[50]),
        .O(result[50]));
  OBUF \result_OBUF[51]_inst 
       (.I(result_OBUF[51]),
        .O(result[51]));
  OBUF \result_OBUF[5]_inst 
       (.I(result_OBUF[5]),
        .O(result[5]));
  OBUF \result_OBUF[6]_inst 
       (.I(result_OBUF[6]),
        .O(result[6]));
  OBUF \result_OBUF[7]_inst 
       (.I(result_OBUF[7]),
        .O(result[7]));
  OBUF \result_OBUF[8]_inst 
       (.I(result_OBUF[8]),
        .O(result[8]));
  OBUF \result_OBUF[9]_inst 
       (.I(result_OBUF[9]),
        .O(result[9]));
  FDPE #(
    .INIT(1'b1)) 
    start_reg_reg
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(1'b0),
        .PRE(reset_IBUF),
        .Q(start_reg));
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
