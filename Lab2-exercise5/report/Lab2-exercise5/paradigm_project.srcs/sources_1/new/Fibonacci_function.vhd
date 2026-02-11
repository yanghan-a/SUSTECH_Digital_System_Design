----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/04/15 17:02:51
-- Design Name: 
-- Module Name: Fibonacci_function - Behavioral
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
use ieee.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Fibonacci_function is
    Port ( clock : in STD_LOGIC;
           reset : in STD_LOGIC;
           n : in STD_LOGIC_VECTOR (5 downto 0);
           result : out STD_LOGIC_VECTOR (51 downto 0);
           ready : out STD_LOGIC);
end Fibonacci_function;

architecture Behavioral of Fibonacci_function is
    type state_type is (idle, load, op1,op2);
    signal n_reg, n_next : std_logic_vector(5 downto 0);
    signal a_reg, a_next : std_logic_vector(51 downto 0);
    signal b_reg, b_next : std_logic_vector(51 downto 0);
    signal output1_reg: std_logic_vector(51 downto 0) :=(others =>'0');
    signal output1_next: std_logic_vector(51 downto 0) :=(others =>'0');
    signal state_reg, state_next : state_type;
    signal start_reg, start_next : STD_LOGIC;
begin
-- state and data registers
process (clock, reset) is
    begin
        if reset = '1' then
            n_reg <= n;
            state_reg <= idle;
            start_reg <= '1';
            a_reg <= (others =>'0');
            b_reg <= (others =>'0');
            output1_reg <= (others =>'0');

        elsif clock 'event and clock='1' then
            n_reg <= n_next;
            b_reg <= b_next;
            a_reg <= a_next;
            state_reg <= state_next;
            start_reg <= start_next;
            output1_reg<=output1_next;
        end if;
end process;
    
-- combinational circuit
process (start_reg, state_reg, a_reg, b_reg, n_reg,output1_reg) is
begin
    -- default value
    a_next <= a_reg;
    b_next <= b_reg;
    n_next <= n_reg;
    output1_next<=output1_reg;
    ready <= '0';
    start_next <= '0';
    case state_reg is
        when idle =>
            if start_reg = '1' then
                state_next <= load;
            else
                state_next <= idle;
                ready<='1';
            end if;
        when load =>
            a_next <= (others =>'0');
            b_next <= std_logic_vector(to_unsigned(1, 52));
            n_next <= n;
            state_next <= op1;
        when op1 =>
            n_next <= n_reg - 1;
            a_next <= a_reg + b_reg;
            if (n_reg = "000010" ) then
                state_next <= idle;
                start_next <= '0';
                output1_next <= a_reg + b_reg;
            elsif (n_reg = "000000")then
                state_next <= idle;
                start_next <= '0';
                output1_next <= a_reg;
            elsif (n_reg = "000001")then
                state_next <= idle;
                start_next <= '0';
                output1_next <= b_reg;
            else
                state_next <= op2;
                output1_next <= a_reg + b_reg;
            end if ;      
        when op2 =>
            n_next <= n_reg - 1;
            b_next <= a_reg + b_reg;
            if (n_reg = "000010" ) then
                state_next <= idle;
                start_next <= '0';
            else
                state_next <= op1;
            end if;
            output1_next <= a_reg + b_reg;
    end case;
end process;
result <= output1_reg;
end Behavioral;
