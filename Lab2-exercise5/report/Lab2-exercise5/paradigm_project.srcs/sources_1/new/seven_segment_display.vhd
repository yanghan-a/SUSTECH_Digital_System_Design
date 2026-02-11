----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/04/01 17:46:25
-- Design Name: 
-- Module Name: seven_segment_display - Behavioral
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
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity seven_segment_display is
    Port ( 
           CLK : in STD_LOGIC;
           RESET : in STD_LOGIC;
           enable: in STD_LOGIC;
           bcd1 : in STD_LOGIC_VECTOR (3 downto 0);--A
           bcd2 : in STD_LOGIC_VECTOR (3 downto 0);--B
           bcd3 : in STD_LOGIC_VECTOR (3 downto 0);--C
           bcd4 : in STD_LOGIC_VECTOR (3 downto 0);--D
           bcd5 : in STD_LOGIC_VECTOR (3 downto 0);
           bcd6 : in STD_LOGIC_VECTOR (3 downto 0);
           bcd7 : in STD_LOGIC_VECTOR (3 downto 0);
           bcd8 : in STD_LOGIC_VECTOR (3 downto 0);
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           select_signal: out STD_LOGIC_VECTOR (7 downto 0));
end seven_segment_display;

architecture Behavioral of seven_segment_display is

    signal scan_cnt, scan_cnt_next: integer range 0 to 7;
--    signal bcd5,bcd6,bcd7,bcd8 :  STD_LOGIC_VECTOR (3 downto 0);
begin
--    bcd5 <= bcd1 + bcd2;--A+B
--    bcd6 <= bcd1 - bcd2;--A-B
--    bcd7 <= bcd3 + bcd4;--C+D
--    bcd8 <= bcd3 - bcd4;--C-D

    
    process (CLK, RESET) is
    begin
        if RESET = '1' then
            scan_cnt <= 0;
            select_signal <="11111110";
        elsif CLK'event and CLK = '1' then
            scan_cnt <= scan_cnt_next;
            case scan_cnt is
                when 0 => select_signal <="11111110";
                when 1 => select_signal <="11111101";
                when 2 => select_signal <="11111011";
                when 3 => select_signal <="11110111";
                when 4 => select_signal <="11101111";
                when 5 => select_signal <="11011111";
                when 6 => select_signal <="10111111";
                when 7 => select_signal <="01111111";
                when others => select_signal <="11111111";
            end case;
            if enable ='1' then
                if scan_cnt_next =7 then
                    scan_cnt_next <= 0;
                 else
                    scan_cnt_next <= scan_cnt_next + 1;
                 end if;
            end if;
        end if;
    end process;
    
    process(scan_cnt) is
    begin 
        -- 根据输入的BCD数字选择对应的数码管显示  gfedcba
        if scan_cnt = 0 then
            case bcd1 is
                when "0000" => seg <= "1000000"; -- 数码管显示0
                when "0001" => seg <= "1111001"; -- 数码管显示1
                when "0010" => seg <= "0100100"; -- 数码管显示2
                when "0011" => seg <= "0110000"; -- 数码管显示3
                when "0100" => seg <= "0011001"; -- 数码管显示4
                when "0101" => seg <= "0010010"; -- 数码管显示5
                when "0110" => seg <= "0000010"; -- 数码管显示6
                when "0111" => seg <= "1111000"; -- 数码管显示7
                when "1000" => seg <= "0000000"; -- 数码管显示8
                when "1001" => seg <= "0010000"; -- 数码管显示9
                when "1010" => seg <= "0001000"; -- 数码管显示10
                when "1011" => seg <= "0000011"; -- 数码管显示11
                when "1100" => seg <= "1000110"; -- 数码管显示12
                when "1101" => seg <= "0100001"; -- 数码管显示13
                when "1110" => seg <= "0000110"; -- 数码管显示14
                when "1111" => seg <= "0001110"; -- 数码管显示15
                --when others => seg <= "1111111"; -- 关闭数码管
            end case;
        elsif scan_cnt = 1 then
            case bcd2 is
                when "0000" => seg <= "1000000"; -- 数码管显示0
                when "0001" => seg <= "1111001"; -- 数码管显示1
                when "0010" => seg <= "0100100"; -- 数码管显示2
                when "0011" => seg <= "0110000"; -- 数码管显示3
                when "0100" => seg <= "0011001"; -- 数码管显示4
                when "0101" => seg <= "0010010"; -- 数码管显示5
                when "0110" => seg <= "0000010"; -- 数码管显示6
                when "0111" => seg <= "1111000"; -- 数码管显示7
                when "1000" => seg <= "0000000"; -- 数码管显示8
                when "1001" => seg <= "0010000"; -- 数码管显示9
                when "1010" => seg <= "0001000"; -- 数码管显示10
                when "1011" => seg <= "0000011"; -- 数码管显示11
                when "1100" => seg <= "1000110"; -- 数码管显示12
                when "1101" => seg <= "0100001"; -- 数码管显示13
                when "1110" => seg <= "0000110"; -- 数码管显示14
                when "1111" => seg <= "0001110"; -- 数码管显示15
                --when others => seg <= "1111111"; -- 关闭数码管
            end case;
        elsif scan_cnt = 2 then
            case bcd3 is
                when "0000" => seg <= "1000000"; -- 数码管显示0
                when "0001" => seg <= "1111001"; -- 数码管显示1
                when "0010" => seg <= "0100100"; -- 数码管显示2
                when "0011" => seg <= "0110000"; -- 数码管显示3
                when "0100" => seg <= "0011001"; -- 数码管显示4
                when "0101" => seg <= "0010010"; -- 数码管显示5
                when "0110" => seg <= "0000010"; -- 数码管显示6
                when "0111" => seg <= "1111000"; -- 数码管显示7
                when "1000" => seg <= "0000000"; -- 数码管显示8
                when "1001" => seg <= "0010000"; -- 数码管显示9
                when "1010" => seg <= "0001000"; -- 数码管显示10
                when "1011" => seg <= "0000011"; -- 数码管显示11
                when "1100" => seg <= "1000110"; -- 数码管显示12
                when "1101" => seg <= "0100001"; -- 数码管显示13
                when "1110" => seg <= "0000110"; -- 数码管显示14
                when "1111" => seg <= "0001110"; -- 数码管显示15
                --when others => seg <= "1111111"; -- 关闭数码管
            end case;
        elsif scan_cnt = 3 then
            case bcd4 is
                when "0000" => seg <= "1000000"; -- 数码管显示0
                when "0001" => seg <= "1111001"; -- 数码管显示1
                when "0010" => seg <= "0100100"; -- 数码管显示2
                when "0011" => seg <= "0110000"; -- 数码管显示3
                when "0100" => seg <= "0011001"; -- 数码管显示4
                when "0101" => seg <= "0010010"; -- 数码管显示5
                when "0110" => seg <= "0000010"; -- 数码管显示6
                when "0111" => seg <= "1111000"; -- 数码管显示7
                when "1000" => seg <= "0000000"; -- 数码管显示8
                when "1001" => seg <= "0010000"; -- 数码管显示9
                when "1010" => seg <= "0001000"; -- 数码管显示10
                when "1011" => seg <= "0000011"; -- 数码管显示11
                when "1100" => seg <= "1000110"; -- 数码管显示12
                when "1101" => seg <= "0100001"; -- 数码管显示13
                when "1110" => seg <= "0000110"; -- 数码管显示14
                when "1111" => seg <= "0001110"; -- 数码管显示15
                --when others => seg <= "1111111"; -- 关闭数码管
            end case;
        elsif scan_cnt = 4 then
            case bcd5 is
                when "0000" => seg <= "1000000"; -- 数码管显示0
                when "0001" => seg <= "1111001"; -- 数码管显示1
                when "0010" => seg <= "0100100"; -- 数码管显示2
                when "0011" => seg <= "0110000"; -- 数码管显示3
                when "0100" => seg <= "0011001"; -- 数码管显示4
                when "0101" => seg <= "0010010"; -- 数码管显示5
                when "0110" => seg <= "0000010"; -- 数码管显示6
                when "0111" => seg <= "1111000"; -- 数码管显示7
                when "1000" => seg <= "0000000"; -- 数码管显示8
                when "1001" => seg <= "0010000"; -- 数码管显示9
                when "1010" => seg <= "0001000"; -- 数码管显示10
                when "1011" => seg <= "0000011"; -- 数码管显示11
                when "1100" => seg <= "1000110"; -- 数码管显示12
                when "1101" => seg <= "0100001"; -- 数码管显示13
                when "1110" => seg <= "0000110"; -- 数码管显示14
                when "1111" => seg <= "0001110"; -- 数码管显示15
                --when others => seg <= "1111111"; -- 关闭数码管
            end case;
        elsif scan_cnt = 5 then
            case bcd6 is
                when "0000" => seg <= "1000000"; -- 数码管显示0
                when "0001" => seg <= "1111001"; -- 数码管显示1
                when "0010" => seg <= "0100100"; -- 数码管显示2
                when "0011" => seg <= "0110000"; -- 数码管显示3
                when "0100" => seg <= "0011001"; -- 数码管显示4
                when "0101" => seg <= "0010010"; -- 数码管显示5
                when "0110" => seg <= "0000010"; -- 数码管显示6
                when "0111" => seg <= "1111000"; -- 数码管显示7
                when "1000" => seg <= "0000000"; -- 数码管显示8
                when "1001" => seg <= "0010000"; -- 数码管显示9
                when "1010" => seg <= "0001000"; -- 数码管显示10
                when "1011" => seg <= "0000011"; -- 数码管显示11
                when "1100" => seg <= "1000110"; -- 数码管显示12
                when "1101" => seg <= "0100001"; -- 数码管显示13
                when "1110" => seg <= "0000110"; -- 数码管显示14
                when "1111" => seg <= "0001110"; -- 数码管显示15
                --when others => seg <= "1111111"; -- 关闭数码管
            end case;
        elsif scan_cnt = 6 then
            case bcd7 is
                when "0000" => seg <= "1000000"; -- 数码管显示0
                when "0001" => seg <= "1111001"; -- 数码管显示1
                when "0010" => seg <= "0100100"; -- 数码管显示2
                when "0011" => seg <= "0110000"; -- 数码管显示3
                when "0100" => seg <= "0011001"; -- 数码管显示4
                when "0101" => seg <= "0010010"; -- 数码管显示5
                when "0110" => seg <= "0000010"; -- 数码管显示6
                when "0111" => seg <= "1111000"; -- 数码管显示7
                when "1000" => seg <= "0000000"; -- 数码管显示8
                when "1001" => seg <= "0010000"; -- 数码管显示9
                when "1010" => seg <= "0001000"; -- 数码管显示10
                when "1011" => seg <= "0000011"; -- 数码管显示11
                when "1100" => seg <= "1000110"; -- 数码管显示12
                when "1101" => seg <= "0100001"; -- 数码管显示13
                when "1110" => seg <= "0000110"; -- 数码管显示14
                when "1111" => seg <= "0001110"; -- 数码管显示15
                --when others => seg <= "1111111"; -- 关闭数码管
            end case;
        elsif scan_cnt = 7 then
            case bcd8 is
                when "0000" => seg <= "1000000"; -- 数码管显示0
                when "0001" => seg <= "1111001"; -- 数码管显示1
                when "0010" => seg <= "0100100"; -- 数码管显示2
                when "0011" => seg <= "0110000"; -- 数码管显示3
                when "0100" => seg <= "0011001"; -- 数码管显示4
                when "0101" => seg <= "0010010"; -- 数码管显示5
                when "0110" => seg <= "0000010"; -- 数码管显示6
                when "0111" => seg <= "1111000"; -- 数码管显示7
                when "1000" => seg <= "0000000"; -- 数码管显示8
                when "1001" => seg <= "0010000"; -- 数码管显示9
                when "1010" => seg <= "0001000"; -- 数码管显示10
                when "1011" => seg <= "0000011"; -- 数码管显示11
                when "1100" => seg <= "1000110"; -- 数码管显示12
                when "1101" => seg <= "0100001"; -- 数码管显示13
                when "1110" => seg <= "0000110"; -- 数码管显示14
                when "1111" => seg <= "0001110"; -- 数码管显示15
                --when others => seg <= "1111111"; -- 关闭数码管
            end case;
        end if;
    end process;
    
end Behavioral;
