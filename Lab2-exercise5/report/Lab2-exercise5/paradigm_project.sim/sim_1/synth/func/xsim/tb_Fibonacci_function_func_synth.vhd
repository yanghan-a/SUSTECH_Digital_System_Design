-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
-- Date        : Thu Apr 18 18:10:22 2024
-- Host        : LaptopYang running 64-bit major release  (build 9200)
-- Command     : write_vhdl -mode funcsim -nolib -force -file
--               D:/Place_for_file/FPGA_files/Lab2-exercise5/paradigm_project.sim/sim_1/synth/func/xsim/tb_Fibonacci_function_func_synth.vhd
-- Design      : Fibonacci_function
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity Fibonacci_function is
  port (
    clock : in STD_LOGIC;
    reset : in STD_LOGIC;
    n : in STD_LOGIC_VECTOR ( 5 downto 0 );
    result : out STD_LOGIC_VECTOR ( 51 downto 0 );
    ready : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of Fibonacci_function : entity is true;
end Fibonacci_function;

architecture STRUCTURE of Fibonacci_function is
  signal a_next : STD_LOGIC;
  signal a_reg : STD_LOGIC_VECTOR ( 51 downto 0 );
  signal \a_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[10]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[11]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[11]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[11]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[11]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[13]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[14]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[15]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[15]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[15]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[15]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[17]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[18]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[19]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[19]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[19]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[19]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[21]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[22]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[23]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[23]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[23]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[23]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[25]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[26]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[27]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[27]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[27]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[27]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[27]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[28]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[29]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[30]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[31]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[31]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[31]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[31]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[31]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[32]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[33]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[34]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[35]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[35]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[35]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[35]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[35]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[36]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[37]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[38]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[39]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[39]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[39]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[39]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[39]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[3]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[3]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[3]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[3]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[40]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[41]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[42]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[43]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[43]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[43]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[43]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[43]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[44]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[45]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[46]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[47]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[47]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[47]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[47]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[47]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[48]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[49]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[50]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[51]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg[51]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[51]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[51]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[51]_i_7_n_0\ : STD_LOGIC;
  signal \a_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[7]_i_3_n_0\ : STD_LOGIC;
  signal \a_reg[7]_i_4_n_0\ : STD_LOGIC;
  signal \a_reg[7]_i_5_n_0\ : STD_LOGIC;
  signal \a_reg[7]_i_6_n_0\ : STD_LOGIC;
  signal \a_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg[9]_i_1_n_0\ : STD_LOGIC;
  signal \a_reg_reg[11]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[11]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[11]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[11]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[15]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[15]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[15]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[15]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[19]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[19]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[19]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[19]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[23]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[23]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[23]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[23]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[27]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[27]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[27]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[27]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[31]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[31]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[35]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[35]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[35]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[35]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[39]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[39]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[39]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[39]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[3]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[3]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[3]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[3]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[43]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[43]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[43]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[43]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[47]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[47]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[47]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[47]_i_2_n_3\ : STD_LOGIC;
  signal \a_reg_reg[51]_i_3_n_1\ : STD_LOGIC;
  signal \a_reg_reg[51]_i_3_n_2\ : STD_LOGIC;
  signal \a_reg_reg[51]_i_3_n_3\ : STD_LOGIC;
  signal \a_reg_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \a_reg_reg[7]_i_2_n_1\ : STD_LOGIC;
  signal \a_reg_reg[7]_i_2_n_2\ : STD_LOGIC;
  signal \a_reg_reg[7]_i_2_n_3\ : STD_LOGIC;
  signal b_next : STD_LOGIC;
  signal \b_next__0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal b_reg : STD_LOGIC_VECTOR ( 51 downto 0 );
  signal clock_IBUF : STD_LOGIC;
  signal clock_IBUF_BUFG : STD_LOGIC;
  signal eqOp : STD_LOGIC;
  signal in6 : STD_LOGIC_VECTOR ( 51 downto 0 );
  signal n_IBUF : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal n_next : STD_LOGIC;
  signal n_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \n_reg[0]_C_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[0]_P_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[1]_C_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[1]_P_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[2]_C_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[2]_P_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[3]_C_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[3]_P_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[4]_C_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[4]_P_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[4]_P_i_3_n_0\ : STD_LOGIC;
  signal \n_reg[5]_C_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[5]_C_i_2_n_0\ : STD_LOGIC;
  signal \n_reg[5]_P_i_2_n_0\ : STD_LOGIC;
  signal \n_reg[5]_P_i_4_n_0\ : STD_LOGIC;
  signal \n_reg_reg[0]_C_n_0\ : STD_LOGIC;
  signal \n_reg_reg[0]_LDC_i_1_n_0\ : STD_LOGIC;
  signal \n_reg_reg[0]_LDC_i_2_n_0\ : STD_LOGIC;
  signal \n_reg_reg[0]_LDC_n_0\ : STD_LOGIC;
  signal \n_reg_reg[0]_P_n_0\ : STD_LOGIC;
  signal \n_reg_reg[1]_C_n_0\ : STD_LOGIC;
  signal \n_reg_reg[1]_LDC_i_1_n_0\ : STD_LOGIC;
  signal \n_reg_reg[1]_LDC_i_2_n_0\ : STD_LOGIC;
  signal \n_reg_reg[1]_LDC_n_0\ : STD_LOGIC;
  signal \n_reg_reg[1]_P_n_0\ : STD_LOGIC;
  signal \n_reg_reg[2]_C_n_0\ : STD_LOGIC;
  signal \n_reg_reg[2]_LDC_i_1_n_0\ : STD_LOGIC;
  signal \n_reg_reg[2]_LDC_i_2_n_0\ : STD_LOGIC;
  signal \n_reg_reg[2]_LDC_n_0\ : STD_LOGIC;
  signal \n_reg_reg[2]_P_n_0\ : STD_LOGIC;
  signal \n_reg_reg[3]_C_n_0\ : STD_LOGIC;
  signal \n_reg_reg[3]_LDC_i_1_n_0\ : STD_LOGIC;
  signal \n_reg_reg[3]_LDC_i_2_n_0\ : STD_LOGIC;
  signal \n_reg_reg[3]_LDC_n_0\ : STD_LOGIC;
  signal \n_reg_reg[3]_P_n_0\ : STD_LOGIC;
  signal \n_reg_reg[4]_C_n_0\ : STD_LOGIC;
  signal \n_reg_reg[4]_LDC_i_1_n_0\ : STD_LOGIC;
  signal \n_reg_reg[4]_LDC_i_2_n_0\ : STD_LOGIC;
  signal \n_reg_reg[4]_LDC_n_0\ : STD_LOGIC;
  signal \n_reg_reg[4]_P_n_0\ : STD_LOGIC;
  signal \n_reg_reg[5]_C_n_0\ : STD_LOGIC;
  signal \n_reg_reg[5]_LDC_i_1_n_0\ : STD_LOGIC;
  signal \n_reg_reg[5]_LDC_i_2_n_0\ : STD_LOGIC;
  signal \n_reg_reg[5]_LDC_n_0\ : STD_LOGIC;
  signal \n_reg_reg[5]_P_n_0\ : STD_LOGIC;
  signal output1 : STD_LOGIC;
  signal output1_BUFG : STD_LOGIC;
  signal \output1_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[10]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[13]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[14]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[17]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[18]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[21]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[22]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[25]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[26]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[27]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[28]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[29]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[30]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[31]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[32]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[33]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[34]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[35]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[36]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[37]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[38]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[39]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[40]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[41]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[42]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[43]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[44]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[45]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[46]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[47]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[48]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[49]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[50]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[51]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \output1_reg[9]_i_1_n_0\ : STD_LOGIC;
  signal ready_OBUF : STD_LOGIC;
  signal reset_IBUF : STD_LOGIC;
  signal reset_IBUF_BUFG : STD_LOGIC;
  signal result_OBUF : STD_LOGIC_VECTOR ( 51 downto 0 );
  signal start_reg : STD_LOGIC;
  signal state_next : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal state_reg : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \NLW_a_reg_reg[51]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state_reg[0]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \FSM_sequential_state_reg[1]_i_1\ : label is "soft_lutpair2";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg_reg[0]\ : label is "load:01,op2:11,op1:10,idle:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg_reg[1]\ : label is "load:01,op2:11,op1:10,idle:00";
  attribute SOFT_HLUTNM of \a_reg[0]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \a_reg[10]_i_1\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \a_reg[11]_i_1\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \a_reg[12]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \a_reg[13]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \a_reg[14]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \a_reg[15]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \a_reg[16]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \a_reg[17]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \a_reg[18]_i_1\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \a_reg[19]_i_1\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \a_reg[1]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \a_reg[20]_i_1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \a_reg[21]_i_1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \a_reg[22]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \a_reg[23]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \a_reg[24]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \a_reg[25]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \a_reg[26]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \a_reg[27]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \a_reg[28]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \a_reg[29]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \a_reg[2]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \a_reg[30]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \a_reg[31]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \a_reg[32]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \a_reg[33]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \a_reg[34]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \a_reg[35]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \a_reg[36]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \a_reg[37]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \a_reg[38]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \a_reg[39]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \a_reg[3]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \a_reg[40]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \a_reg[41]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \a_reg[42]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \a_reg[43]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \a_reg[44]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \a_reg[45]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \a_reg[46]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \a_reg[47]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \a_reg[48]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \a_reg[49]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \a_reg[4]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \a_reg[50]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \a_reg[51]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \a_reg[5]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \a_reg[6]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \a_reg[7]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \a_reg[8]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \a_reg[9]_i_1\ : label is "soft_lutpair53";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \a_reg_reg[11]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[15]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[19]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[23]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[27]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[31]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[35]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[39]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[3]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[43]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[47]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[51]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \a_reg_reg[7]_i_2\ : label is 35;
  attribute SOFT_HLUTNM of \b_reg[0]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \n_reg[0]_P_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \n_reg[1]_P_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \n_reg[2]_C_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \n_reg[3]_C_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \n_reg[4]_C_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \n_reg[4]_P_i_4\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \n_reg[5]_P_i_4\ : label is "soft_lutpair0";
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \n_reg_reg[0]_LDC\ : label is "LDC";
  attribute XILINX_LEGACY_PRIM of \n_reg_reg[1]_LDC\ : label is "LDC";
  attribute XILINX_LEGACY_PRIM of \n_reg_reg[2]_LDC\ : label is "LDC";
  attribute XILINX_LEGACY_PRIM of \n_reg_reg[3]_LDC\ : label is "LDC";
  attribute XILINX_LEGACY_PRIM of \n_reg_reg[4]_LDC\ : label is "LDC";
  attribute XILINX_LEGACY_PRIM of \n_reg_reg[5]_LDC\ : label is "LDC";
  attribute SOFT_HLUTNM of output1_BUFG_inst_i_1 : label is "soft_lutpair4";
  attribute XILINX_LEGACY_PRIM of \output1_reg[0]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[0]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[0]_i_1\ : label is "soft_lutpair6";
  attribute XILINX_LEGACY_PRIM of \output1_reg[10]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[10]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[10]_i_1\ : label is "soft_lutpair11";
  attribute XILINX_LEGACY_PRIM of \output1_reg[11]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[11]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[11]_i_1\ : label is "soft_lutpair11";
  attribute XILINX_LEGACY_PRIM of \output1_reg[12]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[12]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[12]_i_1\ : label is "soft_lutpair12";
  attribute XILINX_LEGACY_PRIM of \output1_reg[13]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[13]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[13]_i_1\ : label is "soft_lutpair12";
  attribute XILINX_LEGACY_PRIM of \output1_reg[14]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[14]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[14]_i_1\ : label is "soft_lutpair13";
  attribute XILINX_LEGACY_PRIM of \output1_reg[15]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[15]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[15]_i_1\ : label is "soft_lutpair13";
  attribute XILINX_LEGACY_PRIM of \output1_reg[16]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[16]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[16]_i_1\ : label is "soft_lutpair14";
  attribute XILINX_LEGACY_PRIM of \output1_reg[17]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[17]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[17]_i_1\ : label is "soft_lutpair14";
  attribute XILINX_LEGACY_PRIM of \output1_reg[18]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[18]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[18]_i_1\ : label is "soft_lutpair15";
  attribute XILINX_LEGACY_PRIM of \output1_reg[19]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[19]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[19]_i_1\ : label is "soft_lutpair15";
  attribute XILINX_LEGACY_PRIM of \output1_reg[1]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[1]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[1]_i_1\ : label is "soft_lutpair6";
  attribute XILINX_LEGACY_PRIM of \output1_reg[20]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[20]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[20]_i_1\ : label is "soft_lutpair16";
  attribute XILINX_LEGACY_PRIM of \output1_reg[21]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[21]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[21]_i_1\ : label is "soft_lutpair16";
  attribute XILINX_LEGACY_PRIM of \output1_reg[22]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[22]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[22]_i_1\ : label is "soft_lutpair17";
  attribute XILINX_LEGACY_PRIM of \output1_reg[23]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[23]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[23]_i_1\ : label is "soft_lutpair17";
  attribute XILINX_LEGACY_PRIM of \output1_reg[24]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[24]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[24]_i_1\ : label is "soft_lutpair18";
  attribute XILINX_LEGACY_PRIM of \output1_reg[25]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[25]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[25]_i_1\ : label is "soft_lutpair18";
  attribute XILINX_LEGACY_PRIM of \output1_reg[26]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[26]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[26]_i_1\ : label is "soft_lutpair19";
  attribute XILINX_LEGACY_PRIM of \output1_reg[27]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[27]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[27]_i_1\ : label is "soft_lutpair19";
  attribute XILINX_LEGACY_PRIM of \output1_reg[28]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[28]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[28]_i_1\ : label is "soft_lutpair20";
  attribute XILINX_LEGACY_PRIM of \output1_reg[29]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[29]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[29]_i_1\ : label is "soft_lutpair20";
  attribute XILINX_LEGACY_PRIM of \output1_reg[2]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[2]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[2]_i_1\ : label is "soft_lutpair7";
  attribute XILINX_LEGACY_PRIM of \output1_reg[30]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[30]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[30]_i_1\ : label is "soft_lutpair21";
  attribute XILINX_LEGACY_PRIM of \output1_reg[31]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[31]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[31]_i_1\ : label is "soft_lutpair21";
  attribute XILINX_LEGACY_PRIM of \output1_reg[32]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[32]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[32]_i_1\ : label is "soft_lutpair22";
  attribute XILINX_LEGACY_PRIM of \output1_reg[33]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[33]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[33]_i_1\ : label is "soft_lutpair22";
  attribute XILINX_LEGACY_PRIM of \output1_reg[34]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[34]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[34]_i_1\ : label is "soft_lutpair23";
  attribute XILINX_LEGACY_PRIM of \output1_reg[35]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[35]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[35]_i_1\ : label is "soft_lutpair23";
  attribute XILINX_LEGACY_PRIM of \output1_reg[36]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[36]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[36]_i_1\ : label is "soft_lutpair24";
  attribute XILINX_LEGACY_PRIM of \output1_reg[37]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[37]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[37]_i_1\ : label is "soft_lutpair24";
  attribute XILINX_LEGACY_PRIM of \output1_reg[38]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[38]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[38]_i_1\ : label is "soft_lutpair25";
  attribute XILINX_LEGACY_PRIM of \output1_reg[39]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[39]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[39]_i_1\ : label is "soft_lutpair25";
  attribute XILINX_LEGACY_PRIM of \output1_reg[3]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[3]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[3]_i_1\ : label is "soft_lutpair7";
  attribute XILINX_LEGACY_PRIM of \output1_reg[40]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[40]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[40]_i_1\ : label is "soft_lutpair26";
  attribute XILINX_LEGACY_PRIM of \output1_reg[41]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[41]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[41]_i_1\ : label is "soft_lutpair26";
  attribute XILINX_LEGACY_PRIM of \output1_reg[42]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[42]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[42]_i_1\ : label is "soft_lutpair27";
  attribute XILINX_LEGACY_PRIM of \output1_reg[43]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[43]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[43]_i_1\ : label is "soft_lutpair27";
  attribute XILINX_LEGACY_PRIM of \output1_reg[44]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[44]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[44]_i_1\ : label is "soft_lutpair28";
  attribute XILINX_LEGACY_PRIM of \output1_reg[45]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[45]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[45]_i_1\ : label is "soft_lutpair28";
  attribute XILINX_LEGACY_PRIM of \output1_reg[46]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[46]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[46]_i_1\ : label is "soft_lutpair29";
  attribute XILINX_LEGACY_PRIM of \output1_reg[47]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[47]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[47]_i_1\ : label is "soft_lutpair29";
  attribute XILINX_LEGACY_PRIM of \output1_reg[48]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[48]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[48]_i_1\ : label is "soft_lutpair30";
  attribute XILINX_LEGACY_PRIM of \output1_reg[49]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[49]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[49]_i_1\ : label is "soft_lutpair30";
  attribute XILINX_LEGACY_PRIM of \output1_reg[4]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[4]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[4]_i_1\ : label is "soft_lutpair8";
  attribute XILINX_LEGACY_PRIM of \output1_reg[50]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[50]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[50]_i_1\ : label is "soft_lutpair31";
  attribute XILINX_LEGACY_PRIM of \output1_reg[51]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[51]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[51]_i_1\ : label is "soft_lutpair31";
  attribute XILINX_LEGACY_PRIM of \output1_reg[5]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[5]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[5]_i_1\ : label is "soft_lutpair8";
  attribute XILINX_LEGACY_PRIM of \output1_reg[6]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[6]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[6]_i_1\ : label is "soft_lutpair9";
  attribute XILINX_LEGACY_PRIM of \output1_reg[7]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[7]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[7]_i_1\ : label is "soft_lutpair9";
  attribute XILINX_LEGACY_PRIM of \output1_reg[8]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[8]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[8]_i_1\ : label is "soft_lutpair10";
  attribute XILINX_LEGACY_PRIM of \output1_reg[9]\ : label is "LD";
  attribute XILINX_LEGACY_PRIM of \output1_reg[9]__0\ : label is "LD";
  attribute SOFT_HLUTNM of \output1_reg[9]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of ready_OBUF_inst_i_1 : label is "soft_lutpair3";
begin
\FSM_sequential_state_reg[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"002E"
    )
        port map (
      I0 => start_reg,
      I1 => state_reg(1),
      I2 => eqOp,
      I3 => b_next,
      O => state_next(0)
    );
\FSM_sequential_state_reg[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"2E"
    )
        port map (
      I0 => b_next,
      I1 => state_reg(1),
      I2 => eqOp,
      O => state_next(1)
    );
\FSM_sequential_state_reg[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000100"
    )
        port map (
      I0 => n_reg(4),
      I1 => n_reg(3),
      I2 => n_reg(5),
      I3 => n_reg(0),
      I4 => n_reg(1),
      I5 => n_reg(2),
      O => eqOp
    );
\FSM_sequential_state_reg_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => '1',
      CLR => reset_IBUF_BUFG,
      D => state_next(0),
      Q => b_next
    );
\FSM_sequential_state_reg_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => '1',
      CLR => reset_IBUF_BUFG,
      D => state_next(1),
      Q => state_reg(1)
    );
\a_reg[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(0),
      O => \a_reg[0]_i_1_n_0\
    );
\a_reg[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(10),
      O => \a_reg[10]_i_1_n_0\
    );
\a_reg[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(11),
      O => \a_reg[11]_i_1_n_0\
    );
\a_reg[11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(11),
      I1 => b_reg(11),
      O => \a_reg[11]_i_3_n_0\
    );
\a_reg[11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(10),
      I1 => b_reg(10),
      O => \a_reg[11]_i_4_n_0\
    );
\a_reg[11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(9),
      I1 => b_reg(9),
      O => \a_reg[11]_i_5_n_0\
    );
\a_reg[11]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(8),
      I1 => b_reg(8),
      O => \a_reg[11]_i_6_n_0\
    );
\a_reg[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(12),
      O => \a_reg[12]_i_1_n_0\
    );
\a_reg[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(13),
      O => \a_reg[13]_i_1_n_0\
    );
\a_reg[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(14),
      O => \a_reg[14]_i_1_n_0\
    );
\a_reg[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(15),
      O => \a_reg[15]_i_1_n_0\
    );
\a_reg[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(15),
      I1 => b_reg(15),
      O => \a_reg[15]_i_3_n_0\
    );
\a_reg[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(14),
      I1 => b_reg(14),
      O => \a_reg[15]_i_4_n_0\
    );
\a_reg[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(13),
      I1 => b_reg(13),
      O => \a_reg[15]_i_5_n_0\
    );
\a_reg[15]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(12),
      I1 => b_reg(12),
      O => \a_reg[15]_i_6_n_0\
    );
\a_reg[16]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(16),
      O => \a_reg[16]_i_1_n_0\
    );
\a_reg[17]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(17),
      O => \a_reg[17]_i_1_n_0\
    );
\a_reg[18]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(18),
      O => \a_reg[18]_i_1_n_0\
    );
\a_reg[19]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(19),
      O => \a_reg[19]_i_1_n_0\
    );
\a_reg[19]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(19),
      I1 => b_reg(19),
      O => \a_reg[19]_i_3_n_0\
    );
\a_reg[19]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(18),
      I1 => b_reg(18),
      O => \a_reg[19]_i_4_n_0\
    );
\a_reg[19]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(17),
      I1 => b_reg(17),
      O => \a_reg[19]_i_5_n_0\
    );
\a_reg[19]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(16),
      I1 => b_reg(16),
      O => \a_reg[19]_i_6_n_0\
    );
\a_reg[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(1),
      O => \a_reg[1]_i_1_n_0\
    );
\a_reg[20]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(20),
      O => \a_reg[20]_i_1_n_0\
    );
\a_reg[21]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(21),
      O => \a_reg[21]_i_1_n_0\
    );
\a_reg[22]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(22),
      O => \a_reg[22]_i_1_n_0\
    );
\a_reg[23]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(23),
      O => \a_reg[23]_i_1_n_0\
    );
\a_reg[23]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(23),
      I1 => b_reg(23),
      O => \a_reg[23]_i_3_n_0\
    );
\a_reg[23]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(22),
      I1 => b_reg(22),
      O => \a_reg[23]_i_4_n_0\
    );
\a_reg[23]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(21),
      I1 => b_reg(21),
      O => \a_reg[23]_i_5_n_0\
    );
\a_reg[23]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(20),
      I1 => b_reg(20),
      O => \a_reg[23]_i_6_n_0\
    );
\a_reg[24]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(24),
      O => \a_reg[24]_i_1_n_0\
    );
\a_reg[25]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(25),
      O => \a_reg[25]_i_1_n_0\
    );
\a_reg[26]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(26),
      O => \a_reg[26]_i_1_n_0\
    );
\a_reg[27]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(27),
      O => \a_reg[27]_i_1_n_0\
    );
\a_reg[27]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(27),
      I1 => b_reg(27),
      O => \a_reg[27]_i_3_n_0\
    );
\a_reg[27]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(26),
      I1 => b_reg(26),
      O => \a_reg[27]_i_4_n_0\
    );
\a_reg[27]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(25),
      I1 => b_reg(25),
      O => \a_reg[27]_i_5_n_0\
    );
\a_reg[27]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(24),
      I1 => b_reg(24),
      O => \a_reg[27]_i_6_n_0\
    );
\a_reg[28]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(28),
      O => \a_reg[28]_i_1_n_0\
    );
\a_reg[29]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(29),
      O => \a_reg[29]_i_1_n_0\
    );
\a_reg[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(2),
      O => \a_reg[2]_i_1_n_0\
    );
\a_reg[30]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(30),
      O => \a_reg[30]_i_1_n_0\
    );
\a_reg[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(31),
      O => \a_reg[31]_i_1_n_0\
    );
\a_reg[31]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(31),
      I1 => b_reg(31),
      O => \a_reg[31]_i_3_n_0\
    );
\a_reg[31]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(30),
      I1 => b_reg(30),
      O => \a_reg[31]_i_4_n_0\
    );
\a_reg[31]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(29),
      I1 => b_reg(29),
      O => \a_reg[31]_i_5_n_0\
    );
\a_reg[31]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(28),
      I1 => b_reg(28),
      O => \a_reg[31]_i_6_n_0\
    );
\a_reg[32]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(32),
      O => \a_reg[32]_i_1_n_0\
    );
\a_reg[33]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(33),
      O => \a_reg[33]_i_1_n_0\
    );
\a_reg[34]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(34),
      O => \a_reg[34]_i_1_n_0\
    );
\a_reg[35]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(35),
      O => \a_reg[35]_i_1_n_0\
    );
\a_reg[35]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(35),
      I1 => b_reg(35),
      O => \a_reg[35]_i_3_n_0\
    );
\a_reg[35]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(34),
      I1 => b_reg(34),
      O => \a_reg[35]_i_4_n_0\
    );
\a_reg[35]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(33),
      I1 => b_reg(33),
      O => \a_reg[35]_i_5_n_0\
    );
\a_reg[35]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(32),
      I1 => b_reg(32),
      O => \a_reg[35]_i_6_n_0\
    );
\a_reg[36]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(36),
      O => \a_reg[36]_i_1_n_0\
    );
\a_reg[37]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(37),
      O => \a_reg[37]_i_1_n_0\
    );
\a_reg[38]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(38),
      O => \a_reg[38]_i_1_n_0\
    );
\a_reg[39]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(39),
      O => \a_reg[39]_i_1_n_0\
    );
\a_reg[39]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(39),
      I1 => b_reg(39),
      O => \a_reg[39]_i_3_n_0\
    );
\a_reg[39]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(38),
      I1 => b_reg(38),
      O => \a_reg[39]_i_4_n_0\
    );
\a_reg[39]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(37),
      I1 => b_reg(37),
      O => \a_reg[39]_i_5_n_0\
    );
\a_reg[39]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(36),
      I1 => b_reg(36),
      O => \a_reg[39]_i_6_n_0\
    );
\a_reg[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(3),
      O => \a_reg[3]_i_1_n_0\
    );
\a_reg[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(3),
      I1 => b_reg(3),
      O => \a_reg[3]_i_3_n_0\
    );
\a_reg[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(2),
      I1 => b_reg(2),
      O => \a_reg[3]_i_4_n_0\
    );
\a_reg[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(1),
      I1 => b_reg(1),
      O => \a_reg[3]_i_5_n_0\
    );
\a_reg[3]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(0),
      I1 => b_reg(0),
      O => \a_reg[3]_i_6_n_0\
    );
\a_reg[40]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(40),
      O => \a_reg[40]_i_1_n_0\
    );
\a_reg[41]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(41),
      O => \a_reg[41]_i_1_n_0\
    );
\a_reg[42]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(42),
      O => \a_reg[42]_i_1_n_0\
    );
\a_reg[43]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(43),
      O => \a_reg[43]_i_1_n_0\
    );
\a_reg[43]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(43),
      I1 => b_reg(43),
      O => \a_reg[43]_i_3_n_0\
    );
\a_reg[43]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(42),
      I1 => b_reg(42),
      O => \a_reg[43]_i_4_n_0\
    );
\a_reg[43]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(41),
      I1 => b_reg(41),
      O => \a_reg[43]_i_5_n_0\
    );
\a_reg[43]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(40),
      I1 => b_reg(40),
      O => \a_reg[43]_i_6_n_0\
    );
\a_reg[44]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(44),
      O => \a_reg[44]_i_1_n_0\
    );
\a_reg[45]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(45),
      O => \a_reg[45]_i_1_n_0\
    );
\a_reg[46]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(46),
      O => \a_reg[46]_i_1_n_0\
    );
\a_reg[47]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(47),
      O => \a_reg[47]_i_1_n_0\
    );
\a_reg[47]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(47),
      I1 => b_reg(47),
      O => \a_reg[47]_i_3_n_0\
    );
\a_reg[47]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(46),
      I1 => b_reg(46),
      O => \a_reg[47]_i_4_n_0\
    );
\a_reg[47]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(45),
      I1 => b_reg(45),
      O => \a_reg[47]_i_5_n_0\
    );
\a_reg[47]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(44),
      I1 => b_reg(44),
      O => \a_reg[47]_i_6_n_0\
    );
\a_reg[48]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(48),
      O => \a_reg[48]_i_1_n_0\
    );
\a_reg[49]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(49),
      O => \a_reg[49]_i_1_n_0\
    );
\a_reg[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(4),
      O => \a_reg[4]_i_1_n_0\
    );
\a_reg[50]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(50),
      O => \a_reg[50]_i_1_n_0\
    );
\a_reg[51]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => b_next,
      I1 => state_reg(1),
      O => a_next
    );
\a_reg[51]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(51),
      O => \a_reg[51]_i_2_n_0\
    );
\a_reg[51]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(51),
      I1 => b_reg(51),
      O => \a_reg[51]_i_4_n_0\
    );
\a_reg[51]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(50),
      I1 => b_reg(50),
      O => \a_reg[51]_i_5_n_0\
    );
\a_reg[51]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(49),
      I1 => b_reg(49),
      O => \a_reg[51]_i_6_n_0\
    );
\a_reg[51]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(48),
      I1 => b_reg(48),
      O => \a_reg[51]_i_7_n_0\
    );
\a_reg[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(5),
      O => \a_reg[5]_i_1_n_0\
    );
\a_reg[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(6),
      O => \a_reg[6]_i_1_n_0\
    );
\a_reg[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(7),
      O => \a_reg[7]_i_1_n_0\
    );
\a_reg[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(7),
      I1 => b_reg(7),
      O => \a_reg[7]_i_3_n_0\
    );
\a_reg[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(6),
      I1 => b_reg(6),
      O => \a_reg[7]_i_4_n_0\
    );
\a_reg[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(5),
      I1 => b_reg(5),
      O => \a_reg[7]_i_5_n_0\
    );
\a_reg[7]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => a_reg(4),
      I1 => b_reg(4),
      O => \a_reg[7]_i_6_n_0\
    );
\a_reg[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(8),
      O => \a_reg[8]_i_1_n_0\
    );
\a_reg[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => in6(9),
      O => \a_reg[9]_i_1_n_0\
    );
\a_reg_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[0]_i_1_n_0\,
      Q => a_reg(0)
    );
\a_reg_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[10]_i_1_n_0\,
      Q => a_reg(10)
    );
\a_reg_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[11]_i_1_n_0\,
      Q => a_reg(11)
    );
\a_reg_reg[11]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[7]_i_2_n_0\,
      CO(3) => \a_reg_reg[11]_i_2_n_0\,
      CO(2) => \a_reg_reg[11]_i_2_n_1\,
      CO(1) => \a_reg_reg[11]_i_2_n_2\,
      CO(0) => \a_reg_reg[11]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(11 downto 8),
      O(3 downto 0) => in6(11 downto 8),
      S(3) => \a_reg[11]_i_3_n_0\,
      S(2) => \a_reg[11]_i_4_n_0\,
      S(1) => \a_reg[11]_i_5_n_0\,
      S(0) => \a_reg[11]_i_6_n_0\
    );
\a_reg_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[12]_i_1_n_0\,
      Q => a_reg(12)
    );
\a_reg_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[13]_i_1_n_0\,
      Q => a_reg(13)
    );
\a_reg_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[14]_i_1_n_0\,
      Q => a_reg(14)
    );
\a_reg_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[15]_i_1_n_0\,
      Q => a_reg(15)
    );
\a_reg_reg[15]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[11]_i_2_n_0\,
      CO(3) => \a_reg_reg[15]_i_2_n_0\,
      CO(2) => \a_reg_reg[15]_i_2_n_1\,
      CO(1) => \a_reg_reg[15]_i_2_n_2\,
      CO(0) => \a_reg_reg[15]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(15 downto 12),
      O(3 downto 0) => in6(15 downto 12),
      S(3) => \a_reg[15]_i_3_n_0\,
      S(2) => \a_reg[15]_i_4_n_0\,
      S(1) => \a_reg[15]_i_5_n_0\,
      S(0) => \a_reg[15]_i_6_n_0\
    );
\a_reg_reg[16]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[16]_i_1_n_0\,
      Q => a_reg(16)
    );
\a_reg_reg[17]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[17]_i_1_n_0\,
      Q => a_reg(17)
    );
\a_reg_reg[18]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[18]_i_1_n_0\,
      Q => a_reg(18)
    );
\a_reg_reg[19]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[19]_i_1_n_0\,
      Q => a_reg(19)
    );
\a_reg_reg[19]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[15]_i_2_n_0\,
      CO(3) => \a_reg_reg[19]_i_2_n_0\,
      CO(2) => \a_reg_reg[19]_i_2_n_1\,
      CO(1) => \a_reg_reg[19]_i_2_n_2\,
      CO(0) => \a_reg_reg[19]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(19 downto 16),
      O(3 downto 0) => in6(19 downto 16),
      S(3) => \a_reg[19]_i_3_n_0\,
      S(2) => \a_reg[19]_i_4_n_0\,
      S(1) => \a_reg[19]_i_5_n_0\,
      S(0) => \a_reg[19]_i_6_n_0\
    );
\a_reg_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[1]_i_1_n_0\,
      Q => a_reg(1)
    );
\a_reg_reg[20]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[20]_i_1_n_0\,
      Q => a_reg(20)
    );
\a_reg_reg[21]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[21]_i_1_n_0\,
      Q => a_reg(21)
    );
\a_reg_reg[22]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[22]_i_1_n_0\,
      Q => a_reg(22)
    );
\a_reg_reg[23]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[23]_i_1_n_0\,
      Q => a_reg(23)
    );
\a_reg_reg[23]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[19]_i_2_n_0\,
      CO(3) => \a_reg_reg[23]_i_2_n_0\,
      CO(2) => \a_reg_reg[23]_i_2_n_1\,
      CO(1) => \a_reg_reg[23]_i_2_n_2\,
      CO(0) => \a_reg_reg[23]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(23 downto 20),
      O(3 downto 0) => in6(23 downto 20),
      S(3) => \a_reg[23]_i_3_n_0\,
      S(2) => \a_reg[23]_i_4_n_0\,
      S(1) => \a_reg[23]_i_5_n_0\,
      S(0) => \a_reg[23]_i_6_n_0\
    );
\a_reg_reg[24]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[24]_i_1_n_0\,
      Q => a_reg(24)
    );
\a_reg_reg[25]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[25]_i_1_n_0\,
      Q => a_reg(25)
    );
\a_reg_reg[26]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[26]_i_1_n_0\,
      Q => a_reg(26)
    );
\a_reg_reg[27]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[27]_i_1_n_0\,
      Q => a_reg(27)
    );
\a_reg_reg[27]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[23]_i_2_n_0\,
      CO(3) => \a_reg_reg[27]_i_2_n_0\,
      CO(2) => \a_reg_reg[27]_i_2_n_1\,
      CO(1) => \a_reg_reg[27]_i_2_n_2\,
      CO(0) => \a_reg_reg[27]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(27 downto 24),
      O(3 downto 0) => in6(27 downto 24),
      S(3) => \a_reg[27]_i_3_n_0\,
      S(2) => \a_reg[27]_i_4_n_0\,
      S(1) => \a_reg[27]_i_5_n_0\,
      S(0) => \a_reg[27]_i_6_n_0\
    );
\a_reg_reg[28]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[28]_i_1_n_0\,
      Q => a_reg(28)
    );
\a_reg_reg[29]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[29]_i_1_n_0\,
      Q => a_reg(29)
    );
\a_reg_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[2]_i_1_n_0\,
      Q => a_reg(2)
    );
\a_reg_reg[30]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[30]_i_1_n_0\,
      Q => a_reg(30)
    );
\a_reg_reg[31]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[31]_i_1_n_0\,
      Q => a_reg(31)
    );
\a_reg_reg[31]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[27]_i_2_n_0\,
      CO(3) => \a_reg_reg[31]_i_2_n_0\,
      CO(2) => \a_reg_reg[31]_i_2_n_1\,
      CO(1) => \a_reg_reg[31]_i_2_n_2\,
      CO(0) => \a_reg_reg[31]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(31 downto 28),
      O(3 downto 0) => in6(31 downto 28),
      S(3) => \a_reg[31]_i_3_n_0\,
      S(2) => \a_reg[31]_i_4_n_0\,
      S(1) => \a_reg[31]_i_5_n_0\,
      S(0) => \a_reg[31]_i_6_n_0\
    );
\a_reg_reg[32]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[32]_i_1_n_0\,
      Q => a_reg(32)
    );
\a_reg_reg[33]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[33]_i_1_n_0\,
      Q => a_reg(33)
    );
\a_reg_reg[34]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[34]_i_1_n_0\,
      Q => a_reg(34)
    );
\a_reg_reg[35]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[35]_i_1_n_0\,
      Q => a_reg(35)
    );
\a_reg_reg[35]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[31]_i_2_n_0\,
      CO(3) => \a_reg_reg[35]_i_2_n_0\,
      CO(2) => \a_reg_reg[35]_i_2_n_1\,
      CO(1) => \a_reg_reg[35]_i_2_n_2\,
      CO(0) => \a_reg_reg[35]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(35 downto 32),
      O(3 downto 0) => in6(35 downto 32),
      S(3) => \a_reg[35]_i_3_n_0\,
      S(2) => \a_reg[35]_i_4_n_0\,
      S(1) => \a_reg[35]_i_5_n_0\,
      S(0) => \a_reg[35]_i_6_n_0\
    );
\a_reg_reg[36]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[36]_i_1_n_0\,
      Q => a_reg(36)
    );
\a_reg_reg[37]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[37]_i_1_n_0\,
      Q => a_reg(37)
    );
\a_reg_reg[38]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[38]_i_1_n_0\,
      Q => a_reg(38)
    );
\a_reg_reg[39]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[39]_i_1_n_0\,
      Q => a_reg(39)
    );
\a_reg_reg[39]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[35]_i_2_n_0\,
      CO(3) => \a_reg_reg[39]_i_2_n_0\,
      CO(2) => \a_reg_reg[39]_i_2_n_1\,
      CO(1) => \a_reg_reg[39]_i_2_n_2\,
      CO(0) => \a_reg_reg[39]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(39 downto 36),
      O(3 downto 0) => in6(39 downto 36),
      S(3) => \a_reg[39]_i_3_n_0\,
      S(2) => \a_reg[39]_i_4_n_0\,
      S(1) => \a_reg[39]_i_5_n_0\,
      S(0) => \a_reg[39]_i_6_n_0\
    );
\a_reg_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[3]_i_1_n_0\,
      Q => a_reg(3)
    );
\a_reg_reg[3]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \a_reg_reg[3]_i_2_n_0\,
      CO(2) => \a_reg_reg[3]_i_2_n_1\,
      CO(1) => \a_reg_reg[3]_i_2_n_2\,
      CO(0) => \a_reg_reg[3]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(3 downto 0),
      O(3 downto 0) => in6(3 downto 0),
      S(3) => \a_reg[3]_i_3_n_0\,
      S(2) => \a_reg[3]_i_4_n_0\,
      S(1) => \a_reg[3]_i_5_n_0\,
      S(0) => \a_reg[3]_i_6_n_0\
    );
\a_reg_reg[40]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[40]_i_1_n_0\,
      Q => a_reg(40)
    );
\a_reg_reg[41]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[41]_i_1_n_0\,
      Q => a_reg(41)
    );
\a_reg_reg[42]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[42]_i_1_n_0\,
      Q => a_reg(42)
    );
\a_reg_reg[43]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[43]_i_1_n_0\,
      Q => a_reg(43)
    );
\a_reg_reg[43]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[39]_i_2_n_0\,
      CO(3) => \a_reg_reg[43]_i_2_n_0\,
      CO(2) => \a_reg_reg[43]_i_2_n_1\,
      CO(1) => \a_reg_reg[43]_i_2_n_2\,
      CO(0) => \a_reg_reg[43]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(43 downto 40),
      O(3 downto 0) => in6(43 downto 40),
      S(3) => \a_reg[43]_i_3_n_0\,
      S(2) => \a_reg[43]_i_4_n_0\,
      S(1) => \a_reg[43]_i_5_n_0\,
      S(0) => \a_reg[43]_i_6_n_0\
    );
\a_reg_reg[44]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[44]_i_1_n_0\,
      Q => a_reg(44)
    );
\a_reg_reg[45]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[45]_i_1_n_0\,
      Q => a_reg(45)
    );
\a_reg_reg[46]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[46]_i_1_n_0\,
      Q => a_reg(46)
    );
\a_reg_reg[47]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[47]_i_1_n_0\,
      Q => a_reg(47)
    );
\a_reg_reg[47]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[43]_i_2_n_0\,
      CO(3) => \a_reg_reg[47]_i_2_n_0\,
      CO(2) => \a_reg_reg[47]_i_2_n_1\,
      CO(1) => \a_reg_reg[47]_i_2_n_2\,
      CO(0) => \a_reg_reg[47]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(47 downto 44),
      O(3 downto 0) => in6(47 downto 44),
      S(3) => \a_reg[47]_i_3_n_0\,
      S(2) => \a_reg[47]_i_4_n_0\,
      S(1) => \a_reg[47]_i_5_n_0\,
      S(0) => \a_reg[47]_i_6_n_0\
    );
\a_reg_reg[48]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[48]_i_1_n_0\,
      Q => a_reg(48)
    );
\a_reg_reg[49]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[49]_i_1_n_0\,
      Q => a_reg(49)
    );
\a_reg_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[4]_i_1_n_0\,
      Q => a_reg(4)
    );
\a_reg_reg[50]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[50]_i_1_n_0\,
      Q => a_reg(50)
    );
\a_reg_reg[51]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[51]_i_2_n_0\,
      Q => a_reg(51)
    );
\a_reg_reg[51]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[47]_i_2_n_0\,
      CO(3) => \NLW_a_reg_reg[51]_i_3_CO_UNCONNECTED\(3),
      CO(2) => \a_reg_reg[51]_i_3_n_1\,
      CO(1) => \a_reg_reg[51]_i_3_n_2\,
      CO(0) => \a_reg_reg[51]_i_3_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => a_reg(50 downto 48),
      O(3 downto 0) => in6(51 downto 48),
      S(3) => \a_reg[51]_i_4_n_0\,
      S(2) => \a_reg[51]_i_5_n_0\,
      S(1) => \a_reg[51]_i_6_n_0\,
      S(0) => \a_reg[51]_i_7_n_0\
    );
\a_reg_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[5]_i_1_n_0\,
      Q => a_reg(5)
    );
\a_reg_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[6]_i_1_n_0\,
      Q => a_reg(6)
    );
\a_reg_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[7]_i_1_n_0\,
      Q => a_reg(7)
    );
\a_reg_reg[7]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \a_reg_reg[3]_i_2_n_0\,
      CO(3) => \a_reg_reg[7]_i_2_n_0\,
      CO(2) => \a_reg_reg[7]_i_2_n_1\,
      CO(1) => \a_reg_reg[7]_i_2_n_2\,
      CO(0) => \a_reg_reg[7]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => a_reg(7 downto 4),
      O(3 downto 0) => in6(7 downto 4),
      S(3) => \a_reg[7]_i_3_n_0\,
      S(2) => \a_reg[7]_i_4_n_0\,
      S(1) => \a_reg[7]_i_5_n_0\,
      S(0) => \a_reg[7]_i_6_n_0\
    );
\a_reg_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[8]_i_1_n_0\,
      Q => a_reg(8)
    );
\a_reg_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => a_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[9]_i_1_n_0\,
      Q => a_reg(9)
    );
\b_reg[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => in6(0),
      I1 => state_reg(1),
      O => \b_next__0\(0)
    );
\b_reg_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \b_next__0\(0),
      Q => b_reg(0)
    );
\b_reg_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[10]_i_1_n_0\,
      Q => b_reg(10)
    );
\b_reg_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[11]_i_1_n_0\,
      Q => b_reg(11)
    );
\b_reg_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[12]_i_1_n_0\,
      Q => b_reg(12)
    );
\b_reg_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[13]_i_1_n_0\,
      Q => b_reg(13)
    );
\b_reg_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[14]_i_1_n_0\,
      Q => b_reg(14)
    );
\b_reg_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[15]_i_1_n_0\,
      Q => b_reg(15)
    );
\b_reg_reg[16]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[16]_i_1_n_0\,
      Q => b_reg(16)
    );
\b_reg_reg[17]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[17]_i_1_n_0\,
      Q => b_reg(17)
    );
\b_reg_reg[18]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[18]_i_1_n_0\,
      Q => b_reg(18)
    );
\b_reg_reg[19]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[19]_i_1_n_0\,
      Q => b_reg(19)
    );
\b_reg_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[1]_i_1_n_0\,
      Q => b_reg(1)
    );
\b_reg_reg[20]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[20]_i_1_n_0\,
      Q => b_reg(20)
    );
\b_reg_reg[21]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[21]_i_1_n_0\,
      Q => b_reg(21)
    );
\b_reg_reg[22]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[22]_i_1_n_0\,
      Q => b_reg(22)
    );
\b_reg_reg[23]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[23]_i_1_n_0\,
      Q => b_reg(23)
    );
\b_reg_reg[24]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[24]_i_1_n_0\,
      Q => b_reg(24)
    );
\b_reg_reg[25]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[25]_i_1_n_0\,
      Q => b_reg(25)
    );
\b_reg_reg[26]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[26]_i_1_n_0\,
      Q => b_reg(26)
    );
\b_reg_reg[27]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[27]_i_1_n_0\,
      Q => b_reg(27)
    );
\b_reg_reg[28]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[28]_i_1_n_0\,
      Q => b_reg(28)
    );
\b_reg_reg[29]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[29]_i_1_n_0\,
      Q => b_reg(29)
    );
\b_reg_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[2]_i_1_n_0\,
      Q => b_reg(2)
    );
\b_reg_reg[30]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[30]_i_1_n_0\,
      Q => b_reg(30)
    );
\b_reg_reg[31]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[31]_i_1_n_0\,
      Q => b_reg(31)
    );
\b_reg_reg[32]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[32]_i_1_n_0\,
      Q => b_reg(32)
    );
\b_reg_reg[33]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[33]_i_1_n_0\,
      Q => b_reg(33)
    );
\b_reg_reg[34]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[34]_i_1_n_0\,
      Q => b_reg(34)
    );
\b_reg_reg[35]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[35]_i_1_n_0\,
      Q => b_reg(35)
    );
\b_reg_reg[36]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[36]_i_1_n_0\,
      Q => b_reg(36)
    );
\b_reg_reg[37]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[37]_i_1_n_0\,
      Q => b_reg(37)
    );
\b_reg_reg[38]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[38]_i_1_n_0\,
      Q => b_reg(38)
    );
\b_reg_reg[39]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[39]_i_1_n_0\,
      Q => b_reg(39)
    );
\b_reg_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[3]_i_1_n_0\,
      Q => b_reg(3)
    );
\b_reg_reg[40]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[40]_i_1_n_0\,
      Q => b_reg(40)
    );
\b_reg_reg[41]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[41]_i_1_n_0\,
      Q => b_reg(41)
    );
\b_reg_reg[42]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[42]_i_1_n_0\,
      Q => b_reg(42)
    );
\b_reg_reg[43]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[43]_i_1_n_0\,
      Q => b_reg(43)
    );
\b_reg_reg[44]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[44]_i_1_n_0\,
      Q => b_reg(44)
    );
\b_reg_reg[45]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[45]_i_1_n_0\,
      Q => b_reg(45)
    );
\b_reg_reg[46]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[46]_i_1_n_0\,
      Q => b_reg(46)
    );
\b_reg_reg[47]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[47]_i_1_n_0\,
      Q => b_reg(47)
    );
\b_reg_reg[48]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[48]_i_1_n_0\,
      Q => b_reg(48)
    );
\b_reg_reg[49]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[49]_i_1_n_0\,
      Q => b_reg(49)
    );
\b_reg_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[4]_i_1_n_0\,
      Q => b_reg(4)
    );
\b_reg_reg[50]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[50]_i_1_n_0\,
      Q => b_reg(50)
    );
\b_reg_reg[51]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[51]_i_2_n_0\,
      Q => b_reg(51)
    );
\b_reg_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[5]_i_1_n_0\,
      Q => b_reg(5)
    );
\b_reg_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[6]_i_1_n_0\,
      Q => b_reg(6)
    );
\b_reg_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[7]_i_1_n_0\,
      Q => b_reg(7)
    );
\b_reg_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[8]_i_1_n_0\,
      Q => b_reg(8)
    );
\b_reg_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => b_next,
      CLR => reset_IBUF_BUFG,
      D => \a_reg[9]_i_1_n_0\,
      Q => b_reg(9)
    );
clock_IBUF_BUFG_inst: unisim.vcomponents.BUFG
     port map (
      I => clock_IBUF,
      O => clock_IBUF_BUFG
    );
clock_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => clock,
      O => clock_IBUF
    );
\n_IBUF[0]_inst\: unisim.vcomponents.IBUF
     port map (
      I => n(0),
      O => n_IBUF(0)
    );
\n_IBUF[1]_inst\: unisim.vcomponents.IBUF
     port map (
      I => n(1),
      O => n_IBUF(1)
    );
\n_IBUF[2]_inst\: unisim.vcomponents.IBUF
     port map (
      I => n(2),
      O => n_IBUF(2)
    );
\n_IBUF[3]_inst\: unisim.vcomponents.IBUF
     port map (
      I => n(3),
      O => n_IBUF(3)
    );
\n_IBUF[4]_inst\: unisim.vcomponents.IBUF
     port map (
      I => n(4),
      O => n_IBUF(4)
    );
\n_IBUF[5]_inst\: unisim.vcomponents.IBUF
     port map (
      I => n(5),
      O => n_IBUF(5)
    );
\n_reg[0]_C_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"22F022FF77F07700"
    )
        port map (
      I0 => \n_reg_reg[0]_LDC_n_0\,
      I1 => \n_reg_reg[0]_P_n_0\,
      I2 => n_IBUF(0),
      I3 => state_reg(1),
      I4 => b_next,
      I5 => \n_reg_reg[0]_C_n_0\,
      O => \n_reg[0]_C_i_1_n_0\
    );
\n_reg[0]_P_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1DFF1D00"
    )
        port map (
      I0 => \n_reg_reg[0]_C_n_0\,
      I1 => \n_reg_reg[0]_LDC_n_0\,
      I2 => \n_reg_reg[0]_P_n_0\,
      I3 => state_reg(1),
      I4 => n_IBUF(0),
      O => \n_reg[0]_P_i_1_n_0\
    );
\n_reg[1]_C_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"99F099FF99F09900"
    )
        port map (
      I0 => n_reg(0),
      I1 => n_reg(1),
      I2 => n_IBUF(1),
      I3 => state_reg(1),
      I4 => b_next,
      I5 => \n_reg_reg[1]_C_n_0\,
      O => \n_reg[1]_C_i_1_n_0\
    );
\n_reg[1]_C_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \n_reg_reg[1]_P_n_0\,
      I1 => \n_reg_reg[1]_LDC_n_0\,
      I2 => \n_reg_reg[1]_C_n_0\,
      O => n_reg(1)
    );
\n_reg[1]_P_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A959FFFFA9590000"
    )
        port map (
      I0 => n_reg(0),
      I1 => \n_reg_reg[1]_C_n_0\,
      I2 => \n_reg_reg[1]_LDC_n_0\,
      I3 => \n_reg_reg[1]_P_n_0\,
      I4 => state_reg(1),
      I5 => n_IBUF(1),
      O => \n_reg[1]_P_i_1_n_0\
    );
\n_reg[1]_P_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \n_reg_reg[0]_P_n_0\,
      I1 => \n_reg_reg[0]_LDC_n_0\,
      I2 => \n_reg_reg[0]_C_n_0\,
      O => n_reg(0)
    );
\n_reg[2]_C_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"ABA8"
    )
        port map (
      I0 => \n_reg[2]_P_i_1_n_0\,
      I1 => state_reg(1),
      I2 => b_next,
      I3 => \n_reg_reg[2]_C_n_0\,
      O => \n_reg[2]_C_i_1_n_0\
    );
\n_reg[2]_P_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A959FFFFA9590000"
    )
        port map (
      I0 => \n_reg[4]_P_i_3_n_0\,
      I1 => \n_reg_reg[2]_C_n_0\,
      I2 => \n_reg_reg[2]_LDC_n_0\,
      I3 => \n_reg_reg[2]_P_n_0\,
      I4 => state_reg(1),
      I5 => n_IBUF(2),
      O => \n_reg[2]_P_i_1_n_0\
    );
\n_reg[3]_C_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"ABA8"
    )
        port map (
      I0 => \n_reg[3]_P_i_1_n_0\,
      I1 => state_reg(1),
      I2 => b_next,
      I3 => \n_reg_reg[3]_C_n_0\,
      O => \n_reg[3]_C_i_1_n_0\
    );
\n_reg[3]_P_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E1FFE100"
    )
        port map (
      I0 => n_reg(2),
      I1 => \n_reg[4]_P_i_3_n_0\,
      I2 => n_reg(3),
      I3 => state_reg(1),
      I4 => n_IBUF(3),
      O => \n_reg[3]_P_i_1_n_0\
    );
\n_reg[4]_C_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"ABA8"
    )
        port map (
      I0 => \n_reg[4]_P_i_1_n_0\,
      I1 => state_reg(1),
      I2 => b_next,
      I3 => \n_reg_reg[4]_C_n_0\,
      O => \n_reg[4]_C_i_1_n_0\
    );
\n_reg[4]_P_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE01FFFFFE010000"
    )
        port map (
      I0 => n_reg(3),
      I1 => \n_reg[4]_P_i_3_n_0\,
      I2 => n_reg(2),
      I3 => n_reg(4),
      I4 => state_reg(1),
      I5 => n_IBUF(4),
      O => \n_reg[4]_P_i_1_n_0\
    );
\n_reg[4]_P_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \n_reg_reg[3]_P_n_0\,
      I1 => \n_reg_reg[3]_LDC_n_0\,
      I2 => \n_reg_reg[3]_C_n_0\,
      O => n_reg(3)
    );
\n_reg[4]_P_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFE2E2E2FFE2"
    )
        port map (
      I0 => \n_reg_reg[0]_C_n_0\,
      I1 => \n_reg_reg[0]_LDC_n_0\,
      I2 => \n_reg_reg[0]_P_n_0\,
      I3 => \n_reg_reg[1]_C_n_0\,
      I4 => \n_reg_reg[1]_LDC_n_0\,
      I5 => \n_reg_reg[1]_P_n_0\,
      O => \n_reg[4]_P_i_3_n_0\
    );
\n_reg[4]_P_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \n_reg_reg[2]_P_n_0\,
      I1 => \n_reg_reg[2]_LDC_n_0\,
      I2 => \n_reg_reg[2]_C_n_0\,
      O => n_reg(2)
    );
\n_reg[5]_C_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"99F099FF99F09900"
    )
        port map (
      I0 => \n_reg[5]_C_i_2_n_0\,
      I1 => n_reg(5),
      I2 => n_IBUF(5),
      I3 => state_reg(1),
      I4 => b_next,
      I5 => \n_reg_reg[5]_C_n_0\,
      O => \n_reg[5]_C_i_1_n_0\
    );
\n_reg[5]_C_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFEEEFE"
    )
        port map (
      I0 => n_reg(3),
      I1 => \n_reg[4]_P_i_3_n_0\,
      I2 => \n_reg_reg[2]_C_n_0\,
      I3 => \n_reg_reg[2]_LDC_n_0\,
      I4 => \n_reg_reg[2]_P_n_0\,
      I5 => n_reg(4),
      O => \n_reg[5]_C_i_2_n_0\
    );
\n_reg[5]_P_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => state_reg(1),
      I1 => b_next,
      O => n_next
    );
\n_reg[5]_P_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E1FFE100"
    )
        port map (
      I0 => n_reg(4),
      I1 => \n_reg[5]_P_i_4_n_0\,
      I2 => n_reg(5),
      I3 => state_reg(1),
      I4 => n_IBUF(5),
      O => \n_reg[5]_P_i_2_n_0\
    );
\n_reg[5]_P_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \n_reg_reg[4]_P_n_0\,
      I1 => \n_reg_reg[4]_LDC_n_0\,
      I2 => \n_reg_reg[4]_C_n_0\,
      O => n_reg(4)
    );
\n_reg[5]_P_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFB8"
    )
        port map (
      I0 => \n_reg_reg[2]_P_n_0\,
      I1 => \n_reg_reg[2]_LDC_n_0\,
      I2 => \n_reg_reg[2]_C_n_0\,
      I3 => \n_reg[4]_P_i_3_n_0\,
      I4 => n_reg(3),
      O => \n_reg[5]_P_i_4_n_0\
    );
\n_reg[5]_P_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \n_reg_reg[5]_P_n_0\,
      I1 => \n_reg_reg[5]_LDC_n_0\,
      I2 => \n_reg_reg[5]_C_n_0\,
      O => n_reg(5)
    );
\n_reg_reg[0]_C\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => '1',
      CLR => \n_reg_reg[0]_LDC_i_2_n_0\,
      D => \n_reg[0]_C_i_1_n_0\,
      Q => \n_reg_reg[0]_C_n_0\
    );
\n_reg_reg[0]_LDC\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \n_reg_reg[0]_LDC_i_2_n_0\,
      D => '1',
      G => \n_reg_reg[0]_LDC_i_1_n_0\,
      GE => '1',
      Q => \n_reg_reg[0]_LDC_n_0\
    );
\n_reg_reg[0]_LDC_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => n_IBUF(0),
      I1 => reset_IBUF,
      O => \n_reg_reg[0]_LDC_i_1_n_0\
    );
\n_reg_reg[0]_LDC_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => reset_IBUF,
      I1 => n_IBUF(0),
      O => \n_reg_reg[0]_LDC_i_2_n_0\
    );
\n_reg_reg[0]_P\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => n_next,
      D => \n_reg[0]_P_i_1_n_0\,
      PRE => \n_reg_reg[0]_LDC_i_1_n_0\,
      Q => \n_reg_reg[0]_P_n_0\
    );
\n_reg_reg[1]_C\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => '1',
      CLR => \n_reg_reg[1]_LDC_i_2_n_0\,
      D => \n_reg[1]_C_i_1_n_0\,
      Q => \n_reg_reg[1]_C_n_0\
    );
\n_reg_reg[1]_LDC\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \n_reg_reg[1]_LDC_i_2_n_0\,
      D => '1',
      G => \n_reg_reg[1]_LDC_i_1_n_0\,
      GE => '1',
      Q => \n_reg_reg[1]_LDC_n_0\
    );
\n_reg_reg[1]_LDC_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => n_IBUF(1),
      I1 => reset_IBUF,
      O => \n_reg_reg[1]_LDC_i_1_n_0\
    );
\n_reg_reg[1]_LDC_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => reset_IBUF,
      I1 => n_IBUF(1),
      O => \n_reg_reg[1]_LDC_i_2_n_0\
    );
\n_reg_reg[1]_P\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => n_next,
      D => \n_reg[1]_P_i_1_n_0\,
      PRE => \n_reg_reg[1]_LDC_i_1_n_0\,
      Q => \n_reg_reg[1]_P_n_0\
    );
\n_reg_reg[2]_C\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => '1',
      CLR => \n_reg_reg[2]_LDC_i_2_n_0\,
      D => \n_reg[2]_C_i_1_n_0\,
      Q => \n_reg_reg[2]_C_n_0\
    );
\n_reg_reg[2]_LDC\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \n_reg_reg[2]_LDC_i_2_n_0\,
      D => '1',
      G => \n_reg_reg[2]_LDC_i_1_n_0\,
      GE => '1',
      Q => \n_reg_reg[2]_LDC_n_0\
    );
\n_reg_reg[2]_LDC_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => n_IBUF(2),
      I1 => reset_IBUF,
      O => \n_reg_reg[2]_LDC_i_1_n_0\
    );
\n_reg_reg[2]_LDC_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => reset_IBUF,
      I1 => n_IBUF(2),
      O => \n_reg_reg[2]_LDC_i_2_n_0\
    );
\n_reg_reg[2]_P\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => n_next,
      D => \n_reg[2]_P_i_1_n_0\,
      PRE => \n_reg_reg[2]_LDC_i_1_n_0\,
      Q => \n_reg_reg[2]_P_n_0\
    );
\n_reg_reg[3]_C\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => '1',
      CLR => \n_reg_reg[3]_LDC_i_2_n_0\,
      D => \n_reg[3]_C_i_1_n_0\,
      Q => \n_reg_reg[3]_C_n_0\
    );
\n_reg_reg[3]_LDC\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \n_reg_reg[3]_LDC_i_2_n_0\,
      D => '1',
      G => \n_reg_reg[3]_LDC_i_1_n_0\,
      GE => '1',
      Q => \n_reg_reg[3]_LDC_n_0\
    );
\n_reg_reg[3]_LDC_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => n_IBUF(3),
      I1 => reset_IBUF,
      O => \n_reg_reg[3]_LDC_i_1_n_0\
    );
\n_reg_reg[3]_LDC_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => reset_IBUF,
      I1 => n_IBUF(3),
      O => \n_reg_reg[3]_LDC_i_2_n_0\
    );
\n_reg_reg[3]_P\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => n_next,
      D => \n_reg[3]_P_i_1_n_0\,
      PRE => \n_reg_reg[3]_LDC_i_1_n_0\,
      Q => \n_reg_reg[3]_P_n_0\
    );
\n_reg_reg[4]_C\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => '1',
      CLR => \n_reg_reg[4]_LDC_i_2_n_0\,
      D => \n_reg[4]_C_i_1_n_0\,
      Q => \n_reg_reg[4]_C_n_0\
    );
\n_reg_reg[4]_LDC\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \n_reg_reg[4]_LDC_i_2_n_0\,
      D => '1',
      G => \n_reg_reg[4]_LDC_i_1_n_0\,
      GE => '1',
      Q => \n_reg_reg[4]_LDC_n_0\
    );
\n_reg_reg[4]_LDC_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => n_IBUF(4),
      I1 => reset_IBUF,
      O => \n_reg_reg[4]_LDC_i_1_n_0\
    );
\n_reg_reg[4]_LDC_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => reset_IBUF,
      I1 => n_IBUF(4),
      O => \n_reg_reg[4]_LDC_i_2_n_0\
    );
\n_reg_reg[4]_P\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => n_next,
      D => \n_reg[4]_P_i_1_n_0\,
      PRE => \n_reg_reg[4]_LDC_i_1_n_0\,
      Q => \n_reg_reg[4]_P_n_0\
    );
\n_reg_reg[5]_C\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => '1',
      CLR => \n_reg_reg[5]_LDC_i_2_n_0\,
      D => \n_reg[5]_C_i_1_n_0\,
      Q => \n_reg_reg[5]_C_n_0\
    );
\n_reg_reg[5]_LDC\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \n_reg_reg[5]_LDC_i_2_n_0\,
      D => '1',
      G => \n_reg_reg[5]_LDC_i_1_n_0\,
      GE => '1',
      Q => \n_reg_reg[5]_LDC_n_0\
    );
\n_reg_reg[5]_LDC_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => n_IBUF(5),
      I1 => reset_IBUF,
      O => \n_reg_reg[5]_LDC_i_1_n_0\
    );
\n_reg_reg[5]_LDC_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => reset_IBUF,
      I1 => n_IBUF(5),
      O => \n_reg_reg[5]_LDC_i_2_n_0\
    );
\n_reg_reg[5]_P\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => n_next,
      D => \n_reg[5]_P_i_2_n_0\,
      PRE => \n_reg_reg[5]_LDC_i_1_n_0\,
      Q => \n_reg_reg[5]_P_n_0\
    );
output1_BUFG_inst: unisim.vcomponents.BUFG
     port map (
      I => output1,
      O => output1_BUFG
    );
output1_BUFG_inst_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => state_reg(1),
      I1 => eqOp,
      O => output1
    );
\output1_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[0]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(0)
    );
\output1_reg[0]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(0)
    );
\output1_reg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(0),
      I1 => a_reg(0),
      I2 => b_next,
      O => \output1_reg[0]_i_1_n_0\
    );
\output1_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[10]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(10)
    );
\output1_reg[10]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(10)
    );
\output1_reg[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(10),
      I1 => a_reg(10),
      I2 => b_next,
      O => \output1_reg[10]_i_1_n_0\
    );
\output1_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[11]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(11)
    );
\output1_reg[11]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(11)
    );
\output1_reg[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(11),
      I1 => a_reg(11),
      I2 => b_next,
      O => \output1_reg[11]_i_1_n_0\
    );
\output1_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[12]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(12)
    );
\output1_reg[12]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(12)
    );
\output1_reg[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(12),
      I1 => a_reg(12),
      I2 => b_next,
      O => \output1_reg[12]_i_1_n_0\
    );
\output1_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[13]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(13)
    );
\output1_reg[13]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(13)
    );
\output1_reg[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(13),
      I1 => a_reg(13),
      I2 => b_next,
      O => \output1_reg[13]_i_1_n_0\
    );
\output1_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[14]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(14)
    );
\output1_reg[14]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(14)
    );
\output1_reg[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(14),
      I1 => a_reg(14),
      I2 => b_next,
      O => \output1_reg[14]_i_1_n_0\
    );
\output1_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[15]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(15)
    );
\output1_reg[15]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(15)
    );
\output1_reg[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(15),
      I1 => a_reg(15),
      I2 => b_next,
      O => \output1_reg[15]_i_1_n_0\
    );
\output1_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[16]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(16)
    );
\output1_reg[16]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(16)
    );
\output1_reg[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(16),
      I1 => a_reg(16),
      I2 => b_next,
      O => \output1_reg[16]_i_1_n_0\
    );
\output1_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[17]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(17)
    );
\output1_reg[17]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(17)
    );
\output1_reg[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(17),
      I1 => a_reg(17),
      I2 => b_next,
      O => \output1_reg[17]_i_1_n_0\
    );
\output1_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[18]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(18)
    );
\output1_reg[18]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(18)
    );
\output1_reg[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(18),
      I1 => a_reg(18),
      I2 => b_next,
      O => \output1_reg[18]_i_1_n_0\
    );
\output1_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[19]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(19)
    );
\output1_reg[19]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(19)
    );
\output1_reg[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(19),
      I1 => a_reg(19),
      I2 => b_next,
      O => \output1_reg[19]_i_1_n_0\
    );
\output1_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[1]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(1)
    );
\output1_reg[1]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(1)
    );
\output1_reg[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(1),
      I1 => a_reg(1),
      I2 => b_next,
      O => \output1_reg[1]_i_1_n_0\
    );
\output1_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[20]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(20)
    );
\output1_reg[20]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(20)
    );
\output1_reg[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(20),
      I1 => a_reg(20),
      I2 => b_next,
      O => \output1_reg[20]_i_1_n_0\
    );
\output1_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[21]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(21)
    );
\output1_reg[21]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(21)
    );
\output1_reg[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(21),
      I1 => a_reg(21),
      I2 => b_next,
      O => \output1_reg[21]_i_1_n_0\
    );
\output1_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[22]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(22)
    );
\output1_reg[22]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(22)
    );
\output1_reg[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(22),
      I1 => a_reg(22),
      I2 => b_next,
      O => \output1_reg[22]_i_1_n_0\
    );
\output1_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[23]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(23)
    );
\output1_reg[23]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(23)
    );
\output1_reg[23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(23),
      I1 => a_reg(23),
      I2 => b_next,
      O => \output1_reg[23]_i_1_n_0\
    );
\output1_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[24]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(24)
    );
\output1_reg[24]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(24)
    );
\output1_reg[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(24),
      I1 => a_reg(24),
      I2 => b_next,
      O => \output1_reg[24]_i_1_n_0\
    );
\output1_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[25]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(25)
    );
\output1_reg[25]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(25)
    );
\output1_reg[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(25),
      I1 => a_reg(25),
      I2 => b_next,
      O => \output1_reg[25]_i_1_n_0\
    );
\output1_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[26]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(26)
    );
\output1_reg[26]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(26)
    );
\output1_reg[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(26),
      I1 => a_reg(26),
      I2 => b_next,
      O => \output1_reg[26]_i_1_n_0\
    );
\output1_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[27]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(27)
    );
\output1_reg[27]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(27)
    );
\output1_reg[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(27),
      I1 => a_reg(27),
      I2 => b_next,
      O => \output1_reg[27]_i_1_n_0\
    );
\output1_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[28]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(28)
    );
\output1_reg[28]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(28)
    );
\output1_reg[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(28),
      I1 => a_reg(28),
      I2 => b_next,
      O => \output1_reg[28]_i_1_n_0\
    );
\output1_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[29]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(29)
    );
\output1_reg[29]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(29)
    );
\output1_reg[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(29),
      I1 => a_reg(29),
      I2 => b_next,
      O => \output1_reg[29]_i_1_n_0\
    );
\output1_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[2]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(2)
    );
\output1_reg[2]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(2)
    );
\output1_reg[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(2),
      I1 => a_reg(2),
      I2 => b_next,
      O => \output1_reg[2]_i_1_n_0\
    );
\output1_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[30]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(30)
    );
\output1_reg[30]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(30)
    );
\output1_reg[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(30),
      I1 => a_reg(30),
      I2 => b_next,
      O => \output1_reg[30]_i_1_n_0\
    );
\output1_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[31]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(31)
    );
\output1_reg[31]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(31)
    );
\output1_reg[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(31),
      I1 => a_reg(31),
      I2 => b_next,
      O => \output1_reg[31]_i_1_n_0\
    );
\output1_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[32]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(32)
    );
\output1_reg[32]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(32)
    );
\output1_reg[32]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(32),
      I1 => a_reg(32),
      I2 => b_next,
      O => \output1_reg[32]_i_1_n_0\
    );
\output1_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[33]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(33)
    );
\output1_reg[33]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(33)
    );
\output1_reg[33]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(33),
      I1 => a_reg(33),
      I2 => b_next,
      O => \output1_reg[33]_i_1_n_0\
    );
\output1_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[34]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(34)
    );
\output1_reg[34]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(34)
    );
\output1_reg[34]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(34),
      I1 => a_reg(34),
      I2 => b_next,
      O => \output1_reg[34]_i_1_n_0\
    );
\output1_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[35]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(35)
    );
\output1_reg[35]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(35)
    );
\output1_reg[35]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(35),
      I1 => a_reg(35),
      I2 => b_next,
      O => \output1_reg[35]_i_1_n_0\
    );
\output1_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[36]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(36)
    );
\output1_reg[36]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(36)
    );
\output1_reg[36]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(36),
      I1 => a_reg(36),
      I2 => b_next,
      O => \output1_reg[36]_i_1_n_0\
    );
\output1_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[37]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(37)
    );
\output1_reg[37]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(37)
    );
\output1_reg[37]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(37),
      I1 => a_reg(37),
      I2 => b_next,
      O => \output1_reg[37]_i_1_n_0\
    );
\output1_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[38]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(38)
    );
\output1_reg[38]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(38)
    );
\output1_reg[38]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(38),
      I1 => a_reg(38),
      I2 => b_next,
      O => \output1_reg[38]_i_1_n_0\
    );
\output1_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[39]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(39)
    );
\output1_reg[39]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(39)
    );
\output1_reg[39]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(39),
      I1 => a_reg(39),
      I2 => b_next,
      O => \output1_reg[39]_i_1_n_0\
    );
\output1_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[3]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(3)
    );
\output1_reg[3]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(3)
    );
\output1_reg[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(3),
      I1 => a_reg(3),
      I2 => b_next,
      O => \output1_reg[3]_i_1_n_0\
    );
\output1_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[40]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(40)
    );
\output1_reg[40]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(40)
    );
\output1_reg[40]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(40),
      I1 => a_reg(40),
      I2 => b_next,
      O => \output1_reg[40]_i_1_n_0\
    );
\output1_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[41]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(41)
    );
\output1_reg[41]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(41)
    );
\output1_reg[41]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(41),
      I1 => a_reg(41),
      I2 => b_next,
      O => \output1_reg[41]_i_1_n_0\
    );
\output1_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[42]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(42)
    );
\output1_reg[42]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(42)
    );
\output1_reg[42]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(42),
      I1 => a_reg(42),
      I2 => b_next,
      O => \output1_reg[42]_i_1_n_0\
    );
\output1_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[43]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(43)
    );
\output1_reg[43]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(43)
    );
\output1_reg[43]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(43),
      I1 => a_reg(43),
      I2 => b_next,
      O => \output1_reg[43]_i_1_n_0\
    );
\output1_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[44]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(44)
    );
\output1_reg[44]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(44)
    );
\output1_reg[44]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(44),
      I1 => a_reg(44),
      I2 => b_next,
      O => \output1_reg[44]_i_1_n_0\
    );
\output1_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[45]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(45)
    );
\output1_reg[45]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(45)
    );
\output1_reg[45]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(45),
      I1 => a_reg(45),
      I2 => b_next,
      O => \output1_reg[45]_i_1_n_0\
    );
\output1_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[46]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(46)
    );
\output1_reg[46]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(46)
    );
\output1_reg[46]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(46),
      I1 => a_reg(46),
      I2 => b_next,
      O => \output1_reg[46]_i_1_n_0\
    );
\output1_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[47]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(47)
    );
\output1_reg[47]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(47)
    );
\output1_reg[47]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(47),
      I1 => a_reg(47),
      I2 => b_next,
      O => \output1_reg[47]_i_1_n_0\
    );
\output1_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[48]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(48)
    );
\output1_reg[48]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(48)
    );
\output1_reg[48]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(48),
      I1 => a_reg(48),
      I2 => b_next,
      O => \output1_reg[48]_i_1_n_0\
    );
\output1_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[49]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(49)
    );
\output1_reg[49]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(49)
    );
\output1_reg[49]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(49),
      I1 => a_reg(49),
      I2 => b_next,
      O => \output1_reg[49]_i_1_n_0\
    );
\output1_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[4]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(4)
    );
\output1_reg[4]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(4)
    );
\output1_reg[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(4),
      I1 => a_reg(4),
      I2 => b_next,
      O => \output1_reg[4]_i_1_n_0\
    );
\output1_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[50]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(50)
    );
\output1_reg[50]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(50)
    );
\output1_reg[50]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(50),
      I1 => a_reg(50),
      I2 => b_next,
      O => \output1_reg[50]_i_1_n_0\
    );
\output1_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[51]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(51)
    );
\output1_reg[51]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(51)
    );
\output1_reg[51]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(51),
      I1 => a_reg(51),
      I2 => b_next,
      O => \output1_reg[51]_i_1_n_0\
    );
\output1_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[5]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(5)
    );
\output1_reg[5]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(5)
    );
\output1_reg[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(5),
      I1 => a_reg(5),
      I2 => b_next,
      O => \output1_reg[5]_i_1_n_0\
    );
\output1_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[6]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(6)
    );
\output1_reg[6]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(6)
    );
\output1_reg[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(6),
      I1 => a_reg(6),
      I2 => b_next,
      O => \output1_reg[6]_i_1_n_0\
    );
\output1_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[7]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(7)
    );
\output1_reg[7]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(7)
    );
\output1_reg[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(7),
      I1 => a_reg(7),
      I2 => b_next,
      O => \output1_reg[7]_i_1_n_0\
    );
\output1_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[8]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(8)
    );
\output1_reg[8]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(8)
    );
\output1_reg[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(8),
      I1 => a_reg(8),
      I2 => b_next,
      O => \output1_reg[8]_i_1_n_0\
    );
\output1_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \output1_reg[9]_i_1_n_0\,
      G => output1_BUFG,
      GE => '1',
      Q => result_OBUF(9)
    );
\output1_reg[9]__0\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => '0',
      G => reset_IBUF_BUFG,
      GE => '1',
      Q => result_OBUF(9)
    );
\output1_reg[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => b_reg(9),
      I1 => a_reg(9),
      I2 => b_next,
      O => \output1_reg[9]_i_1_n_0\
    );
ready_OBUF_inst: unisim.vcomponents.OBUF
     port map (
      I => ready_OBUF,
      O => ready
    );
ready_OBUF_inst_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => b_next,
      I1 => state_reg(1),
      O => ready_OBUF
    );
reset_IBUF_BUFG_inst: unisim.vcomponents.BUFG
     port map (
      I => reset_IBUF,
      O => reset_IBUF_BUFG
    );
reset_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => reset,
      O => reset_IBUF
    );
\result_OBUF[0]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(0),
      O => result(0)
    );
\result_OBUF[10]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(10),
      O => result(10)
    );
\result_OBUF[11]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(11),
      O => result(11)
    );
\result_OBUF[12]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(12),
      O => result(12)
    );
\result_OBUF[13]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(13),
      O => result(13)
    );
\result_OBUF[14]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(14),
      O => result(14)
    );
\result_OBUF[15]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(15),
      O => result(15)
    );
\result_OBUF[16]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(16),
      O => result(16)
    );
\result_OBUF[17]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(17),
      O => result(17)
    );
\result_OBUF[18]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(18),
      O => result(18)
    );
\result_OBUF[19]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(19),
      O => result(19)
    );
\result_OBUF[1]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(1),
      O => result(1)
    );
\result_OBUF[20]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(20),
      O => result(20)
    );
\result_OBUF[21]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(21),
      O => result(21)
    );
\result_OBUF[22]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(22),
      O => result(22)
    );
\result_OBUF[23]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(23),
      O => result(23)
    );
\result_OBUF[24]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(24),
      O => result(24)
    );
\result_OBUF[25]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(25),
      O => result(25)
    );
\result_OBUF[26]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(26),
      O => result(26)
    );
\result_OBUF[27]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(27),
      O => result(27)
    );
\result_OBUF[28]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(28),
      O => result(28)
    );
\result_OBUF[29]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(29),
      O => result(29)
    );
\result_OBUF[2]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(2),
      O => result(2)
    );
\result_OBUF[30]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(30),
      O => result(30)
    );
\result_OBUF[31]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(31),
      O => result(31)
    );
\result_OBUF[32]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(32),
      O => result(32)
    );
\result_OBUF[33]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(33),
      O => result(33)
    );
\result_OBUF[34]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(34),
      O => result(34)
    );
\result_OBUF[35]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(35),
      O => result(35)
    );
\result_OBUF[36]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(36),
      O => result(36)
    );
\result_OBUF[37]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(37),
      O => result(37)
    );
\result_OBUF[38]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(38),
      O => result(38)
    );
\result_OBUF[39]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(39),
      O => result(39)
    );
\result_OBUF[3]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(3),
      O => result(3)
    );
\result_OBUF[40]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(40),
      O => result(40)
    );
\result_OBUF[41]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(41),
      O => result(41)
    );
\result_OBUF[42]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(42),
      O => result(42)
    );
\result_OBUF[43]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(43),
      O => result(43)
    );
\result_OBUF[44]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(44),
      O => result(44)
    );
\result_OBUF[45]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(45),
      O => result(45)
    );
\result_OBUF[46]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(46),
      O => result(46)
    );
\result_OBUF[47]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(47),
      O => result(47)
    );
\result_OBUF[48]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(48),
      O => result(48)
    );
\result_OBUF[49]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(49),
      O => result(49)
    );
\result_OBUF[4]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(4),
      O => result(4)
    );
\result_OBUF[50]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(50),
      O => result(50)
    );
\result_OBUF[51]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(51),
      O => result(51)
    );
\result_OBUF[5]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(5),
      O => result(5)
    );
\result_OBUF[6]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(6),
      O => result(6)
    );
\result_OBUF[7]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(7),
      O => result(7)
    );
\result_OBUF[8]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(8),
      O => result(8)
    );
\result_OBUF[9]_inst\: unisim.vcomponents.OBUF
     port map (
      I => result_OBUF(9),
      O => result(9)
    );
start_reg_reg: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clock_IBUF_BUFG,
      CE => '1',
      D => '0',
      PRE => reset_IBUF_BUFG,
      Q => start_reg
    );
end STRUCTURE;
