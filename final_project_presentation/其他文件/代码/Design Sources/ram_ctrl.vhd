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

entity ram_ctrl is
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
           ram2_rd_data_input : in STD_LOGIC_VECTOR (11 downto 0);
           
           ram1_wr_en : out STD_LOGIC;
           ram1_wr_data : out STD_LOGIC_VECTOR (11 downto 0);
           ram1_wr_addr : out STD_LOGIC_VECTOR (18 downto 0);
           ram1_rd_en : out STD_LOGIC;
           ram1_rd_addr : out STD_LOGIC_VECTOR (18 downto 0);
           ram2_wr_en : out STD_LOGIC;
           ram2_wr_data : out STD_LOGIC_VECTOR (11 downto 0);
           ram2_wr_addr : out STD_LOGIC_VECTOR (18 downto 0);
           ram2_rd_en : out STD_LOGIC;
           ram2_rd_addr : out STD_LOGIC_VECTOR (18 downto 0));
end ram_ctrl;

architecture Behavioral of ram_ctrl is
    type state_type is (idle, wram1, wram2_rram1,wram1_rram2);
    signal state : state_type;
    
    signal ram1_wr_en_temp :  STD_LOGIC;                        
    signal ram1_wr_data_temp :  STD_LOGIC_VECTOR (11 downto 0); 
    signal ram1_wr_addr_temp :  STD_LOGIC_VECTOR (18 downto 0); 
    signal ram1_rd_en_temp :  STD_LOGIC;                        
    signal ram1_rd_addr_temp :  STD_LOGIC_VECTOR (18 downto 0); 
    signal ram2_wr_en_temp :  STD_LOGIC;                        
    signal ram2_wr_data_temp :  STD_LOGIC_VECTOR (11 downto 0); 
    signal ram2_wr_addr_temp :  STD_LOGIC_VECTOR (18 downto 0); 
    signal ram2_rd_en_temp :  STD_LOGIC;                        
    signal ram2_rd_addr_temp :  STD_LOGIC_VECTOR (18 downto 0);
begin
   ram1_wr_en<= ram1_wr_en_temp ;
   ram1_wr_data<= ram1_wr_data_temp;
   ram1_wr_addr<= ram1_wr_addr_temp;
   ram1_rd_en<= ram1_rd_en_temp ;
   ram1_rd_addr<= ram1_rd_addr_temp;
   ram2_wr_en<= ram2_wr_en_temp ;
   ram2_wr_data<= ram2_wr_data_temp;
   ram2_wr_addr<= ram2_wr_addr_temp;
   ram2_rd_en<= ram2_rd_en_temp ;
   ram2_rd_addr<= ram2_rd_addr_temp;

--处理状态转换
process(wr_clk,sys_rst) is
    begin
    if sys_rst = '1' then
            rd_data <= (others =>'0');
            state <= idle;
            
            ram1_wr_en_temp <= '0';
            ram1_wr_data_temp<= (others =>'0');
            ram1_wr_addr_temp<= (others =>'0');
            
            ram2_wr_en_temp <= '0';
            ram2_wr_data_temp<= (others =>'0');
            ram2_wr_addr_temp<= (others =>'0');
            
            ram1_rd_en_temp <= '0';
            ram1_rd_addr_temp<= (others =>'0');    
            
            ram2_rd_en_temp <= '0';
            ram2_rd_addr_temp<= (others =>'0');
    elsif wr_clk'event and wr_clk = '1' then--上升沿转换状态
        if wr_en = '1' and state = idle and wr_addr = 307200 then
            state <= wram1;
        elsif wr_en = '1' and state = wram1 and wr_addr = 307200 then
            state <= wram2_rram1;
        elsif wr_en = '1' and state = wram2_rram1 and wr_addr = 307200 then
            state <= wram1_rram2;          
        end if;
    end if;
end process;
--用来处理写ram1
process (wr_clk ) is    
    begin      
        if wr_clk'event and wr_clk = '1' and  sys_rst = '0' then--下降沿存储数据
        ram1_wr_en_temp <= '0';
        ram1_wr_data_temp<= (others =>'0');
        ram1_wr_addr_temp<= (others =>'0');
            case state is
                when idle=>
                    null;
                when wram1 =>
                    if wr_en ='1' then
                        ram1_wr_en_temp <= '1';
                        ram1_wr_data_temp <= wr_data;
                        ram1_wr_addr_temp <= wr_addr;
                    end if;
                when wram2_rram1 =>
                    null;
                when wram1_rram2 =>
                    if wr_en ='1' then
                        ram1_wr_en_temp <= '1';
                        ram1_wr_data_temp <= wr_data;
                        ram1_wr_addr_temp <= wr_addr;
                    end if;
            end case; 
        end if;
end process ;
--用来处理写ram2
process (wr_clk) is    
    begin      
        if wr_clk'event and wr_clk = '1'  and  sys_rst = '0' then--下降沿存储数据
        ram2_wr_en_temp <= '0';
        ram2_wr_data_temp<= (others =>'0');
        ram2_wr_addr_temp<= (others =>'0');
            case state is
                when idle=>
                    null;
                when wram1 =>
                    null;
                when wram2_rram1 =>
                    if wr_en ='1' then
                        ram2_wr_en_temp <= '1';
                        ram2_wr_data_temp <= wr_data;
                        ram2_wr_addr_temp <= wr_addr;
                    end if;   
                when wram1_rram2 =>
                    null;
            end case; 

        end if;
end process ;

--用来处理读ram1
process (rd_clk ) is    
    begin      
        if rd_clk'event and rd_clk = '1' and  sys_rst = '0' then--下降沿存储数据
        ram1_rd_en_temp <= '0';
        ram1_rd_addr_temp<= (others =>'0'); 
            case state is
                when idle=>
                    null;
                when wram1 =>
                    null;
                when wram2_rram1 =>
                    if rd_en ='1' then
                        ram1_rd_en_temp <= '1';
                        ram1_rd_addr_temp <= rd_addr;
                        rd_data <= ram1_rd_data_input;
                    end if; 
                when wram1_rram2 =>
                    null;
            end case; 
        end if;
end process ;

--用来处理读ram2
process (rd_clk) is    
    begin      
        if rd_clk'event and rd_clk = '1'  and  sys_rst = '0' then--下降沿存储数据
        ram2_rd_en_temp <= '0';
        ram2_rd_addr_temp<= (others =>'0');
            case state is
                when idle=>
                    null;
                when wram1 =>
                    null;
                when wram2_rram1 =>
                    null;  
                when wram1_rram2 =>
                    if rd_en ='1' then
                        ram2_rd_en_temp <= '1';
                        ram2_rd_addr_temp <= rd_addr;
                        rd_data <= ram2_rd_data_input;
                    end if;
            end case; 

        end if;
end process ;

--用来处理读取数据的输出
--process (rd_clk) is    
--    begin
--        if rd_clk'event and rd_clk = '1' and  sys_rst = '0' then
--            case state is
--                when idle=>
--                    rd_data <= (others =>'0');
--                when wram1 =>
--                    rd_data <= (others =>'0');
--                when wram2_rram1 =>
--                    rd_data <= ram1_rd_data_input;
--                when wram1_rram2 =>
--                    rd_data <= ram2_rd_data_input;
--            end case; 
--        end if;
--end process ;
end Behavioral;
