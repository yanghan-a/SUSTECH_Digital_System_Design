----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/03/25 17:41:32
-- Design Name: 
-- Module Name: divider - Behavioral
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
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity frequency_divider is
    Port ( CLK : in STD_LOGIC;       
           RESET : in STD_LOGIC;
           DataOut : out STD_LOGIC);
end frequency_divider;

architecture Behavioral of frequency_divider is
    signal Reg, Reg_Next : std_logic_vector (26 downto 0);
    constant n : integer  := 10**5;
begin
    process (CLK, RESET) is
    begin
    if RESET = '1' then
        Reg <=(others =>'0');
    elsif CLK'event and CLK='1' then
        Reg <= Reg_Next;
    end if;
    end process;
    -- next-state logic
    Reg_next <= (others =>'0') when Reg=n-1 else Reg+1;
    -- Output logic
    DataOut <= '1' when Reg=n-1 else '0';
    --DataOut <= Reg;


end Behavioral;
