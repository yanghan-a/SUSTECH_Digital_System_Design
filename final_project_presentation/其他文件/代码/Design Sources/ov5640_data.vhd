----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/20 22:25:38
-- Design Name: 
-- Module Name: ov5640_data - Behavioral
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

entity ov5640_data is
    Port ( ov5640_pclk : in STD_LOGIC;
           reset : in STD_LOGIC;
           ov5640_vs : in STD_LOGIC;
           ov5640_href : in STD_LOGIC;
           ov5640_data_in : in STD_LOGIC_VECTOR (7 downto 0);
           ov5640_wr_addr : out STD_LOGIC_VECTOR (18 downto 0);
           ov5640_wr_en : out STD_LOGIC;
           ov5640_data_out : out STD_LOGIC_VECTOR (11 downto 0));
end ov5640_data;

architecture Behavioral of ov5640_data is
    signal data_temp     : std_logic_vector(15 downto 0) := (others => '0');
    signal address      : std_logic_vector(18 downto 0) := (others => '0');
    signal address_next : std_logic_vector(18 downto 0) := (others => '0');
    signal wr_hold      : std_logic_vector( 1 downto 0)  := (others => '0');
   
    signal flag : STD_LOGIC := '0';
    
    --定义一个信号用来丢弃前几十帧的数据
    signal dump: std_logic_vector( 5 downto 0)  := (others => '0');
begin
--用来对帧数进行计数
process (ov5640_vs, reset) is    
    begin
        if reset = '1' then
            dump <= (others =>'0');
        elsif ov5640_vs = '1' then
            if dump <30 then
                dump <= dump+1;            
            elsif  dump>=30 then
                dump <= dump;
            end if;
        end if;
end process ;

--用来处理cnt_6ms计数
process (ov5640_pclk, reset) is    
    begin
        if reset = '1' then
            ov5640_wr_addr <= (others =>'0');
            ov5640_wr_en <= '0';
            ov5640_data_out <= (others =>'0');
            flag <= '0';
        elsif ov5640_pclk'event and ov5640_pclk = '1' then
            if dump >=30 then
                if ov5640_vs ='1' then
                    ov5640_wr_addr <= (others =>'0');
                    address_next <= (others =>'0');
                    wr_hold <= (others =>'0');
                    flag <= '1';
                elsif flag ='1' and ov5640_href = '1' then
                    
                    ov5640_data_out <= data_temp(11 downto 8)&data_temp(7 downto 4)&data_temp(3 downto 0);
                    ov5640_wr_addr <= address_next;
                    ov5640_wr_en <= wr_hold(1);
--                    wr_hold <= wr_hold(0)&(ov5640_href and not wr_hold(0));--这里有问题需要改成hs，因为我们的摄像头没有href，只有hs
                    wr_hold <= wr_hold(0)&( not wr_hold(0));

                    data_temp <= data_temp(7 downto 0) & ov5640_data_in;
                    
                    if wr_hold(1) = '1' then
                       address_next <= std_logic_vector(unsigned(address_next)+1);
                    end if;
                else
                    ov5640_wr_addr <= (others =>'0');
                    ov5640_wr_en <= '0';
                    ov5640_data_out <= (others =>'0');       
                end if;
            end if;
        end if;
end process ;

end Behavioral;
