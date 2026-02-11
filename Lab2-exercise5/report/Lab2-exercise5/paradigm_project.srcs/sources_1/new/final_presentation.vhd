----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/04/21 15:34:16
-- Design Name: 
-- Module Name: final_presentation - Behavioral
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
USE ieee.numeric_std.ALL;

entity final_presentation is
    Port ( clock : in STD_LOGIC;
           reset : in STD_LOGIC;
           n : in STD_LOGIC_VECTOR (5 downto 0);
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           select_signal: out STD_LOGIC_VECTOR (7 downto 0);
           ready: out std_logic 
--           result : out STD_LOGIC_VECTOR (51 downto 0)
           );
end final_presentation;

architecture Behavioral of final_presentation is
    component final_segment_display is
    Port ( 
           CLK : in STD_LOGIC;
           RESET : in STD_LOGIC;
           
           bcd1 : in STD_LOGIC_VECTOR (3 downto 0);
           bcd2 : in STD_LOGIC_VECTOR (3 downto 0);
           bcd3 : in STD_LOGIC_VECTOR (3 downto 0);
           bcd4 : in STD_LOGIC_VECTOR (3 downto 0);
           bcd5 : in STD_LOGIC_VECTOR (3 downto 0);
           bcd6 : in STD_LOGIC_VECTOR (3 downto 0);
           bcd7 : in STD_LOGIC_VECTOR (3 downto 0);
           bcd8 : in STD_LOGIC_VECTOR (3 downto 0);
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           select_signal: out STD_LOGIC_VECTOR (7 downto 0));
    end component;
    
    component Fibonacci_function is
        Port ( clock : in STD_LOGIC;
               reset : in STD_LOGIC;
               n : in STD_LOGIC_VECTOR (5 downto 0);
               
               result : out STD_LOGIC_VECTOR (51 downto 0);
               ready : out STD_LOGIC);
    end component;

    signal bcd1 : STD_LOGIC_VECTOR (3 downto 0);
    signal bcd2 : STD_LOGIC_VECTOR (3 downto 0);
    signal bcd3 : STD_LOGIC_VECTOR (3 downto 0);
    signal bcd4 : STD_LOGIC_VECTOR (3 downto 0);
    signal bcd5 : STD_LOGIC_VECTOR (3 downto 0);
    signal bcd6 : STD_LOGIC_VECTOR (3 downto 0);
    signal bcd7 : STD_LOGIC_VECTOR (3 downto 0);
    signal bcd8 : STD_LOGIC_VECTOR (3 downto 0);
    
--    signal result_temp :STD_LOGIC_VECTOR (51 downto 0);
    signal result_half :STD_LOGIC_VECTOR (51 downto 0);
--    signal ready :STD_LOGIC;
    
    signal input_integer : integer;
    signal output_integer1 : integer;
    signal output_integer2 : integer;
    signal output_integer3 : integer;
    signal output_integer4 : integer;
    signal output_integer5 : integer;
    signal output_integer6 : integer;
    signal output_integer7 : integer;
    signal output_integer8 : integer;
begin

    Fibonacci: Fibonacci_function port map(clock =>clock,reset=>reset,n=>n, result=> result_half, ready=>ready);
    display: final_segment_display port map(CLK => clock, RESET=>reset,bcd1=>bcd1,bcd2=>bcd2,bcd3=>bcd3,bcd4=>bcd4,
    bcd5=>bcd5,bcd6=>bcd6,bcd7=>bcd7,bcd8=>bcd8,seg=>seg,select_signal=>select_signal);
    bcd1 <= result_half(3 downto 0);
    bcd2 <= result_half(7 downto 4);
    bcd3 <= result_half(11 downto 8);
    bcd4 <= result_half(15 downto 12);
    bcd5 <= result_half(19 downto 16);
    bcd6 <= result_half(23 downto 20);
    bcd7 <= result_half(27 downto 24);
    bcd8 <= result_half(31 downto 28);
--如果使用10进制去表示，由于VHDL的整数为32位，因此在斐波那契46还在范围内，后面的就不在范围内了
--    input_integer <= to_integer(unsigned(result_half));
--    -- 获取每一位的值
--    output_integer1 <= input_integer mod 10;
--    output_integer2 <= (input_integer / 10) mod 10;
--    output_integer3 <= (input_integer / 100) mod 10;
--    output_integer4 <= (input_integer / 1000) mod 10;
--    output_integer5 <= (input_integer / 10000) mod 10;
--    output_integer6 <= (input_integer / 100000) mod 10;
--    output_integer7 <= (input_integer / 1000000) mod 10;
--    output_integer8 <= (input_integer / 10000000) mod 10;
--    bcd1 <= std_logic_vector(to_unsigned( output_integer1, bcd1'length));
--    bcd2 <= std_logic_vector(to_unsigned( output_integer2, bcd2'length));
--    bcd3 <= std_logic_vector(to_unsigned( output_integer3, bcd3'length));
--    bcd4 <= std_logic_vector(to_unsigned( output_integer4, bcd4'length));
--    bcd5 <= std_logic_vector(to_unsigned( output_integer5, bcd5'length));
--    bcd6 <= std_logic_vector(to_unsigned( output_integer6, bcd6'length));
--    bcd7 <= std_logic_vector(to_unsigned( output_integer7, bcd7'length));
--    bcd8 <= std_logic_vector(to_unsigned( output_integer8, bcd8'length));

end Behavioral;
