----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/24 14:31:59
-- Design Name: 
-- Module Name: top_memory - Behavioral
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

entity top_memory is
    Port ( wr_clk : in STD_LOGIC;
           rd_clk : in STD_LOGIC;
           sys_rst : in STD_LOGIC;
           wr_data : in STD_LOGIC_VECTOR (11 downto 0);
           wr_addr : in STD_LOGIC_VECTOR (18 downto 0);
           wr_en : in STD_LOGIC;
           rd_addr : in STD_LOGIC_VECTOR (18 downto 0);
           rd_en : in STD_LOGIC;
           rd_data : out STD_LOGIC_VECTOR (11 downto 0));
end top_memory;

architecture Behavioral of top_memory is
    component ram_ctrl1 is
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
   end component ;
    COMPONENT blk_mem_gen_0
      PORT (
        clka : IN STD_LOGIC;
        wea : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
        addra : IN STD_LOGIC_VECTOR(18 DOWNTO 0);
        dina : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
        clkb : IN STD_LOGIC;
        enb : IN STD_LOGIC;
        addrb : IN STD_LOGIC_VECTOR(18 DOWNTO 0);
        doutb : OUT STD_LOGIC_VECTOR(11 DOWNTO 0)
      );
    END COMPONENT;

    signal ram1_wr_en :std_logic ;
    signal ram1_wr_addr: std_logic_vector (18 downto 0);
    signal ram1_wr_data: std_logic_vector (11 downto 0);
    signal ram1_rd_en :std_logic ;
    signal ram1_rd_addr: std_logic_vector (18 downto 0);
    signal ram1_rd_data: std_logic_vector (11 downto 0);
    
    signal ram1_wr_en_vector :std_logic_vector (0 downto 0);
begin
    uut_ram_ctrl:ram_ctrl1 
    port map(
        wr_clk               =>wr_clk,
        rd_clk            =>rd_clk,
        sys_rst         =>sys_rst,
        wr_data         =>wr_data,
        wr_addr          =>wr_addr,
        wr_en           =>wr_en,
        rd_addr         =>rd_addr,
        rd_data          =>rd_data,
        rd_en           =>rd_en,
        ram1_rd_data_input => ram1_rd_data,
        
        ram1_wr_en            =>ram1_wr_en,
        ram1_wr_data          =>ram1_wr_data,
        ram1_wr_addr          =>ram1_wr_addr,
        ram1_rd_en           =>ram1_rd_en,
        ram1_rd_addr          =>ram1_rd_addr
        );
        
    ram1_wr_en_vector(0) <= ram1_wr_en;
    uut_blk_mem_gen_0 : blk_mem_gen_0
      PORT MAP (
        clka => wr_clk,
        wea => ram1_wr_en_vector,
        addra => ram1_wr_addr,
        dina => ram1_wr_data,
        clkb => rd_clk,
        enb => ram1_rd_en,
        addrb => ram1_rd_addr,
        doutb => ram1_rd_data
      );

end Behavioral;
