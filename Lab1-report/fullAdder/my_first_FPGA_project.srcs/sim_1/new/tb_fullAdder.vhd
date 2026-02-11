----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/02/27 00:16:22
-- Design Name: 
-- Module Name: tb_fullAdder - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_fullAdder is
--  Port ( );
end tb_fullAdder;

architecture test of tb_fullAdder is
component fullAdder is -- declare the component under test
    port (
        A, B, Cin: in std_logic;
        sum, carry: out std_logic
        );
end component fullAdder;
signal A_tb, B_tb, Cin_tb: std_logic;
-- Observed signals - to connect test bench to UUT output ports
signal sum_tb, carry_tb: std_logic;
begin
    -- Create an instance of the half_adder circuit.
    uut: fullAdder port map (A =>A_tb, B => B_tb, Cin => Cin_tb, sum =>
    sum_tb, carry => carry_tb);
        A_tb <= '1', '0' after 10 ns, '1' after 20 ns, '0' after 30 ns,'1' after 40 ns, '0' after 50 ns,'1' after 60 ns, '0' after 70 ns;
    B_tb <= '0', '1' after 20 ns,'0' after 40 ns,'1' after 60 ns;
    Cin_tb<='0','1' after 10 ns, '0' after 20 ns, '1' after 50 ns, '0' after 60 ns;
    -- Signal assignment statements generating stimulus values 
--    A_tb <= '0', '0' after 10 ns, '0' after 20 ns, '0' after 30 ns,
--    '1' after 40 ns, '1' after 50 ns,'1' after 60 ns, '1' after 70 ns;
--    B_tb <= '0', '0' after 10 ns, '1' after 20 ns, '1' after 30 ns,
--    '0' after 40 ns, '0' after 50 ns,'1' after 60 ns, '1' after 70 ns;
--    Cin_tb <= '0', '1' after 10 ns, '0' after 20 ns, '1' after 30 ns,
--    '0' after 40 ns, '1' after 50 ns,'0' after 60 ns, '1' after 70 ns;
end architecture test;

