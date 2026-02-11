----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/24 14:40:51
-- Design Name: 
-- Module Name: ram_ctrl - Behavioral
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
use ieee.NUMERIC_STD.ALL;
use ieee.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ram_ctrl1 is
    Port ( wr_clk : in STD_LOGIC;
           rd_clk : in STD_LOGIC;
           sys_rst : in STD_LOGIC;
           wr_data : in STD_LOGIC_VECTOR (11 downto 0);
           wr_addr : in STD_LOGIC_VECTOR (18 downto 0);
           wr_en : in STD_LOGIC;
           rd_addr : in STD_LOGIC_VECTOR (18 downto 0);
           
           rd_data : out STD_LOGIC_VECTOR (11 downto 0);
           
           rd_en : in STD_LOGIC;
           ram1_rd_data_input : in STD_LOGIC_VECTOR (11 downto 0);
           
           ram1_wr_en : out STD_LOGIC;
           ram1_wr_data : out STD_LOGIC_VECTOR (11 downto 0);
           ram1_wr_addr : out STD_LOGIC_VECTOR (18 downto 0);
           
           ram1_rd_en : out STD_LOGIC;
           ram1_rd_addr : out STD_LOGIC_VECTOR (18 downto 0));
end ram_ctrl1;

architecture Behavioral of ram_ctrl1 is
    type state_type is (idle, wram1);
    signal state : state_type;
    
begin
--处理状态转换
process(wr_clk,sys_rst) is
    begin
    if sys_rst = '1' then
        state <= idle;
    elsif wr_clk'event and wr_clk = '0' then--下降沿转换状态
        if wr_en = '1' and state = idle then
            state <= wram1; 
        end if;
    end if;
end process;
--处理ram1的写使能，写地址，写数据
process(wr_clk,sys_rst) is
    begin
    if sys_rst = '1' then
        ram1_wr_en <= '0';
        ram1_wr_addr <=(others=>'0');
        ram1_wr_data <=(others=>'0');
    elsif wr_clk'event and wr_clk = '0' then--下降沿读取写入的数据
        case state is
            when idle=>
                ram1_wr_en <= '0';
                ram1_wr_addr <=(others=>'0');
                ram1_wr_data <=(others=>'0');
            when wram1 =>
                if wr_en ='1' then
                    ram1_wr_en <= '1';
                    ram1_wr_addr <=wr_addr;
                    ram1_wr_data <=wr_data;
                else
                    ram1_wr_en <= '0';
                    ram1_wr_addr <=(others=>'0');
                    ram1_wr_data <=(others=>'0');
                end if;
            end case; 
    end if;
end process;

--处理ram1的读使能，读地址，读数据
process (rd_clk,sys_rst) is    
    begin     
    if sys_rst = '1' then
        ram1_rd_en <= '0';
        ram1_rd_addr <=(others=>'0');
    elsif rd_clk'event and rd_clk = '0' then--下降沿存储数据
        case state is
            when idle=>
                ram1_rd_en <= '0';
                ram1_rd_addr <=(others=>'0');
            when wram1 =>
                if rd_en ='1' then
                    ram1_rd_en <= '1';
                    ram1_rd_addr <= rd_addr;
                else
                    ram1_rd_en <= '0';
                    ram1_rd_addr <=(others=>'0');
                end if;
            end case; 
    end if;
end process ;


rd_data <= ram1_rd_data_input when sys_rst /= '1' else (others=>'0');
----处理数据输出
--process (rd_clk,sys_rst) is    
--    begin     
--    if sys_rst = '1' then
--        rd_data <=(others=>'0');
--    elsif rd_clk'event and rd_clk = '1' then--下降沿存储数据
--        case state is
--            when idle=>
--                rd_data <=(others=>'0');
--            when wram1 =>
--                rd_data <=ram1_rd_data_input;
--            end case; 
--    end if;
--end process ;

end Behavioral;
