-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
-- Date        : Mon Mar  4 16:20:45 2024
-- Host        : LAPTOP-2V0E1O8M running 64-bit major release  (build 9200)
-- Command     : write_vhdl -mode funcsim -nolib -force -file
--               D:/Place_for_file/FPGA_files/fullAdder/my_first_FPGA_project.sim/sim_1/impl/func/xsim/tb_fullAdder_func_impl.vhd
-- Design      : fullAdder
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fullAdder is
  port (
    A : in STD_LOGIC;
    B : in STD_LOGIC;
    Cin : in STD_LOGIC;
    sum : out STD_LOGIC;
    carry : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of fullAdder : entity is true;
  attribute ECO_CHECKSUM : string;
  attribute ECO_CHECKSUM of fullAdder : entity is "8fb6efe";
end fullAdder;

architecture STRUCTURE of fullAdder is
  signal A_IBUF : STD_LOGIC;
  signal B_IBUF : STD_LOGIC;
  signal Cin_IBUF : STD_LOGIC;
  signal carry_OBUF : STD_LOGIC;
  signal sum_OBUF : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of carry_OBUF_inst_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of sum_OBUF_inst_i_1 : label is "soft_lutpair0";
begin
A_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => A,
      O => A_IBUF
    );
B_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => B,
      O => B_IBUF
    );
Cin_IBUF_inst: unisim.vcomponents.IBUF
     port map (
      I => Cin,
      O => Cin_IBUF
    );
carry_OBUF_inst: unisim.vcomponents.OBUF
     port map (
      I => carry_OBUF,
      O => carry
    );
carry_OBUF_inst_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => Cin_IBUF,
      I1 => B_IBUF,
      I2 => A_IBUF,
      O => carry_OBUF
    );
sum_OBUF_inst: unisim.vcomponents.OBUF
     port map (
      I => sum_OBUF,
      O => sum
    );
sum_OBUF_inst_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => Cin_IBUF,
      I1 => A_IBUF,
      I2 => B_IBUF,
      O => sum_OBUF
    );
end STRUCTURE;
