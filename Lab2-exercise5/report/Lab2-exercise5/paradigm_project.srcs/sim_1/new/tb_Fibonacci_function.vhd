----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/04/15 18:03:17
-- Design Name: 
-- Module Name: tb_Fibonacci_function - Behavioral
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
use IEEE.NUMERIC_STD.ALL;
use ieee.std_logic_arith.all;

entity tb_Fibonacci_function is
--  Port ( );
end tb_Fibonacci_function;

architecture Behavioral of tb_Fibonacci_function is
    -- Component Declaration for the Unit Under Test (UUT)
    COMPONENT Fibonacci_function
    Port ( clock : in STD_LOGIC;
           reset : in STD_LOGIC;
           n : in STD_LOGIC_VECTOR (5 downto 0);
           result : out STD_LOGIC_VECTOR (51 downto 0);
           ready : out STD_LOGIC);
    END COMPONENT;
    --Inputs
    signal clock : std_logic := '0';
    signal reset : std_logic := '0';
    signal n : std_logic_vector (5 downto 0)  :="011001";
    --Outputs
    signal result : std_logic_vector(51 downto 0);
    signal ready : std_logic := '0';
    -- Clock period definitions
    constant clock_period : time := 20ns;
BEGIN
    -- Instantiate the Unit Under Test (UUT)
    uut: Fibonacci_function PORT MAP (
        n =>n,
        clock => clock,
        reset => reset,
        result => result,
        ready => ready
    );
    -- clock process definitions
    clock_process :process
    begin
        clock <= '0';
        wait for clock_period/2;
        clock <= '1';
        wait for clock_period/2;
    end process;
    -- reset process definitions
    reset_process:process
    begin
        reset <= '1';
        for i in 1 to 2 loop
        wait until clock='1';
        end loop;
        reset <='0';
        wait;
    end process;
end Behavioral;
