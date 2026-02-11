----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/04/15 16:33:55
-- Design Name: 
-- Module Name: binary_FSM - Behavioral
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

entity binary_FSM is
    Port ( bit_serial : in STD_LOGIC;
           clock : in STD_LOGIC;
           reset : in STD_LOGIC;
           ready: out std_logic;
           bit_output : out STD_LOGIC);
end binary_FSM;

architecture Behavioral of binary_FSM is
    type state_type is (s0, s1, s2, s3);
    signal r_reg, r_next : std_logic;
    signal state_reg, state_next : state_type;

begin
-- state and data registers
process (clock, reset) is
    begin
        if reset = '1' then
            state_reg <= s0;
            r_reg <= '0';
        elsif clock 'event and clock='1' then
            state_reg <= state_next;
            r_reg <= r_next;
        end if;
end process;
    
-- combinational circuit
process (state_reg, r_reg,bit_serial) is
begin
    -- default value
    r_next <= r_reg;
    ready <= '0';
    case state_reg is
        when s0 =>
            if bit_serial = '1' then
                state_next <= s1;
                r_next <= '0';
            else
                state_next <= s0;
                r_next <= '0';
            end if;                
        when s1 =>
            if bit_serial = '1' then
                state_next <= s1;
                r_next <= '0';
            else
                state_next <= s2;
                r_next <= '0';
            end if;
        when s2 =>
            if bit_serial = '1' then
                state_next <= s3;
                r_next <= '1';
            else
                state_next <= s0;
                r_next <= '0';
            end if;
        when s3 =>
            if bit_serial = '1' then
                state_next <= s3;
                r_next <= '1';
            else
                state_next <= s3;
                r_next <= '1';
            end if;
    end case;
end process;
 
bit_output <= r_reg;

end Behavioral;
