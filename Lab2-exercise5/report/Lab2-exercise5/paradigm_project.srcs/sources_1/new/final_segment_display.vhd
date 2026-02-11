----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/04/01 20:08:09
-- Design Name: 
-- Module Name: final_segment_display - Behavioral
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

entity final_segment_display is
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
end final_segment_display;

architecture Behavioral of final_segment_display is
    component frequency_divider is
        Port ( CLK : in STD_LOGIC;       
               RESET : in STD_LOGIC;
               DataOut : out STD_LOGIC);
    end component;
    
    component seven_segment_display is
        Port ( 
           CLK : in STD_LOGIC;
           RESET : in STD_LOGIC;
           enable: in STD_LOGIC;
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
    signal divider_reg :STD_LOGIC;
begin
    divider: frequency_divider port map(CLK => CLK, DataOut => divider_reg, RESET=>RESET);
    display: seven_segment_display port map(CLK => CLK, enable => divider_reg, RESET=>RESET,bcd1=>bcd1,bcd2=>bcd2,bcd3=>bcd3,bcd4=>bcd4,
    bcd5=>bcd5,bcd6=>bcd6,bcd7=>bcd7,bcd8=>bcd8,seg=>seg,select_signal=>select_signal);


end Behavioral;
