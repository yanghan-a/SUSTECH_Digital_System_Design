----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/21 20:20:25
-- Design Name: 
-- Module Name: power_ctrl - Behavioral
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
use ieee.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity power_ctrl is
    Port ( clock_50m : in STD_LOGIC;--50MHz
           sys_reset : in STD_LOGIC;
           ov5640_reset : out STD_LOGIC;
           ov5640_pwdn : out STD_LOGIC;
           power_done : out STD_LOGIC);
end power_ctrl;

architecture Behavioral of power_ctrl is
    constant DELAY_2MS: integer:=100000;
    constant DELAY_6MS: integer:=300000;
    constant DELAY_21MS: integer:=1050000;
    
    signal cnt_2ms :std_logic_vector(16 downto 0);
    signal cnt_6ms :std_logic_vector(18 downto 0);
    signal cnt_21ms :std_logic_vector(20 downto 0);
    
    signal ov5640_pwdn_temp:STD_LOGIC:='1';
    signal ov5640_reset_temp:STD_LOGIC:='0';
begin
--用来处理cnt_6ms计数
process (clock_50m, sys_reset) is    
    begin
        if sys_reset = '1' then
            cnt_6ms <= (others=>'0');
        elsif clock_50m'event and clock_50m = '1' then
            if ov5640_pwdn_temp = '1' then
                cnt_6ms <= cnt_6ms +1;
            end if;
            if cnt_6ms >= DELAY_6MS then
                cnt_6ms <= cnt_6ms;
                ov5640_pwdn_temp<='0';
            end if;
        end if;
end process ;
--用来处理cnt_2ms计数
process (clock_50m, sys_reset) is    
    begin
        if sys_reset = '1' then
            cnt_2ms <= (others=>'0');
        elsif clock_50m'event and clock_50m = '1' then
            if ov5640_pwdn_temp = '0' and ov5640_reset_temp='0' then
                cnt_2ms <= cnt_2ms +1;
            end if;
            if cnt_2ms >= DELAY_2MS then
                cnt_2ms <= cnt_2ms;
                ov5640_reset_temp<='1';
            end if;
        end if;
    end process ;    
--用来处理cnt_21ms计数
process (clock_50m, sys_reset) is    
    begin
        if sys_reset = '1' then
            cnt_21ms <= (others=>'0');
        elsif clock_50m'event and clock_50m = '1' then
            if ov5640_reset_temp='1' then
                cnt_21ms <= cnt_21ms +1;
            end if;
            if cnt_21ms >= DELAY_21MS then
                cnt_21ms <= cnt_21ms;
            end if;
        end if;
    end process ;
    
ov5640_pwdn <= '0' when cnt_6ms >= DELAY_6MS  else '1';
ov5640_reset <= '1' when cnt_2ms >= DELAY_2MS  else '0';
power_done <= '1' when cnt_21ms >= DELAY_21MS  else '0';
end Behavioral;
