----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/24 17:41:30
-- Design Name: 
-- Module Name: tb_top_memory - Behavioral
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

entity tb_top_memory is
--  Port ( );
end tb_top_memory;

architecture Behavioral of tb_top_memory is
    component top_memory is
    Port ( wr_clk :  in STD_LOGIC;
           rd_clk :  in STD_LOGIC;
           sys_rst : in STD_LOGIC;
           wr_data : in STD_LOGIC_VECTOR (11 downto 0);
           wr_addr : in STD_LOGIC_VECTOR (18 downto 0);
           wr_en :   in STD_LOGIC;
           rd_addr : in STD_LOGIC_VECTOR (18 downto 0);
           rd_en :   in STD_LOGIC;
           rd_data : out STD_LOGIC_VECTOR (11 downto 0));
    end component ;
    --Inputs
    signal wr_clk : std_logic ;
    signal rd_clk : std_logic ;
    
    signal sys_rst : std_logic ;
    
    signal wr_en : std_logic ;
    signal rd_en : std_logic ;
    
    signal wr_data : std_logic_vector (11 downto 0) := (others=>'0');
    
    
    signal wr_addr : std_logic_vector (18 downto 0):= (others=>'0');
    signal rd_addr : std_logic_vector (18 downto 0):= (others=>'0');
    
    --outputs
    signal rd_data : std_logic_vector (11 downto 0);
    -- Clock period definitions
    constant wr_clk_period : time := 20ns;
    constant rd_clk_period : time := 40ns;
begin
    uut_top_memory: top_memory
    port map(
            wr_clk => wr_clk,
            rd_clk =>  rd_clk,
            sys_rst=> sys_rst,
            wr_data => wr_data,
            wr_addr => wr_addr,
            wr_en => wr_en,
            rd_addr => rd_addr,
            rd_en => rd_en,
            rd_data => rd_data
             );
-- i2c_sclk process definitions
    i2c_sclk_process :process
    begin
        wr_clk <= '0';
        wait for wr_clk_period/2;
        wr_clk <= '1';
        wait for wr_clk_period/2;
    end process;
-- rd_clk process definitions
    rd_clk_process :process
    begin
        rd_clk <= '0';
        wait for rd_clk_period/2;
        rd_clk <= '1';
        wait for rd_clk_period/2;
    end process;
    
    
    -- wr_en wr_data wr_addr process definitions
    wr_en_process:process
    begin
        wr_en <= '0';
        for i in 1 to 2 loop
        wait until wr_clk='1';
        end loop;
        wr_en <='1';
        wr_data <= wr_data+1;
        if wr_addr = 307200-1 then
            wr_addr <= (others =>'0');
        else
            wr_addr <=wr_addr+1;
        end if;
        wait until wr_clk='1';
    end process;
   -- rd_en process definitions
    rd_en_process:process
    begin
        rd_en <= '0';
        for i in 1 to 3 loop
        wait until rd_clk='1';
        end loop;
        rd_en <='1';
        if rd_addr = 307200-1 then
            rd_addr <= (others =>'0');
        else
            rd_addr <=rd_addr+1;
        end if;
        wait until rd_clk='1';
    end process; 
      
    -- sys_rst process definitions
    sys_rst_process:process
    begin
        sys_rst <= '1';
        for i in 1 to 10 loop
        wait until wr_clk='1';
        end loop;
        sys_rst <='0';
        wait;
    end process;
end Behavioral;
