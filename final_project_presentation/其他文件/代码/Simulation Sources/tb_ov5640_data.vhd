----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/23 19:29:54
-- Design Name: 
-- Module Name: tb_ov5640_data - Behavioral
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

entity tb_ov5640_data is
--  Port ( );
end tb_ov5640_data;

architecture Behavioral of tb_ov5640_data is
    component ov5640_data is
    Port ( ov5640_pclk : in STD_LOGIC;
           reset : in STD_LOGIC;
           ov5640_vs : in STD_LOGIC;
           ov5640_href : in STD_LOGIC;
           ov5640_data_in : in STD_LOGIC_VECTOR (7 downto 0);
           ov5640_wr_addr : out STD_LOGIC_VECTOR (18 downto 0);
           ov5640_wr_en : out STD_LOGIC;
           ov5640_data_out : out STD_LOGIC_VECTOR (11 downto 0));
    end component;
    --Inputs
    signal clock : std_logic ;
    signal reset : std_logic ;
    signal ov5640_vs : std_logic ;
    signal ov5640_href : std_logic ;
    signal ov5640_data_in : STD_LOGIC_VECTOR (7 downto 0):="00000000";
    --outputs
    signal ov5640_wr_addr : STD_LOGIC_VECTOR (18 downto 0);
    signal ov5640_wr_en : std_logic;
    signal ov5640_data_out : STD_LOGIC_VECTOR (11 downto 0);
    
    -- Clock period definitions
    constant clock_period : time := 40ns;
       
begin
    uut_ov5640_data :ov5640_data 
    port map(
            ov5640_pclk   =>clock,
            reset    =>reset,
            ov5640_vs    =>ov5640_vs,
            ov5640_href    =>ov5640_href,
            ov5640_data_in    =>ov5640_data_in,
            ov5640_wr_addr    =>ov5640_wr_addr,
            ov5640_wr_en    =>ov5640_wr_en,
            ov5640_data_out    =>ov5640_data_out    
            );
-- clock process definitions
    clock_process :process
    begin
        clock <= '0';
        wait for clock_period/2;
        clock <= '1';
        wait for clock_period/2;
    end process;
    -- reset process definitions
    reset_process:process
    begin
        reset <= '1';
        for i in 1 to 10 loop
        wait until clock='1';
        end loop;
        reset <='0';
        wait;
    end process;
    
    -- href process definitions
    href_process:process
    begin
        ov5640_href <= '0';
        for i in 1 to 25 loop
        wait until clock='1';
        end loop;
        ov5640_href <= '1';
        for i in 1 to 60 loop
        wait until clock='1';
        end loop;
        ov5640_href <= '0';
        for i in 1 to 40 loop
        wait until clock='1';
        end loop;
        ov5640_href <= '1';
        for i in 1 to 60 loop
        wait until clock='1';
        end loop;
        ov5640_href <= '0';
        for i in 1 to 40 loop
        wait until clock='1';
        end loop;
        ov5640_href <= '1';
        for i in 1 to 60 loop
        wait until clock='1';
        end loop;
        ov5640_href <= '0';
        for i in 1 to 20 loop
        wait until clock='1';
        end loop;
    end process;
    -- vs process definitions
    vs_process:process
    begin
        ov5640_vs <='1';
        for i in 1 to 5 loop
        wait until clock='1';
        end loop;
        ov5640_vs <='0';
        for i in 1 to 300 loop
        wait until clock='1';
        end loop;
    end process;
    
   -- rd_en process definitions
    rd_en_process:process
    begin
        if ov5640_data_in = 307200-1 then
            ov5640_data_in <= (others =>'0');
        else
            ov5640_data_in <=ov5640_data_in+1;
        end if;
        wait until clock='1';
    end process; 
end Behavioral;
