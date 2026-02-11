----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/25 15:04:44
-- Design Name: 
-- Module Name: tb_vga_control - Behavioral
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

entity tb_vga_control is
--  Port ( );
end tb_vga_control;

architecture Behavioral of tb_vga_control is
    component vga_control
    Port ( clk_25m          : in STD_LOGIC;
           reset            : in STD_LOGIC;
           data_in          : in STD_LOGIC_VECTOR (11 downto 0);
           choose_mode      : in STD_LOGIC;
           pix_x            : out STD_LOGIC_VECTOR (11 downto 0);
           pix_y             : out STD_LOGIC_VECTOR (11 downto 0);
           data_index           : out STD_LOGIC_VECTOR (18 downto 0);
           data_request          : out STD_LOGIC;
           data_out          : out STD_LOGIC_VECTOR (11 downto 0);
           sync_h           : out STD_LOGIC;
           sync_v            : out STD_LOGIC);
   end component ;
    --Inputs
    signal clk_25m : std_logic ;
    signal reset : std_logic ;
    signal choose_mode : std_logic :='0';
    
    signal data_in : std_logic_vector (11 downto 0) := (others=>'0');
    
    --outputs
    signal pix_x : std_logic_vector (11 downto 0) := (others=>'0'); 
    signal pix_y : std_logic_vector (11 downto 0) := (others=>'0');
    
    signal sync_h : std_logic ;
    signal sync_v : std_logic ;
    signal data_request : std_logic ;
    signal data_out : std_logic_vector (11 downto 0) := (others=>'0');
    signal data_index : std_logic_vector (18 downto 0) := (others=>'0');
    

    -- Clock period definitions
    constant clk_25m_period : time := 40ns;
    
begin
    uut_vga_control:vga_control
    port map(
    clk_25m      => clk_25m      ,
    reset        =>   reset    ,
    data_in      =>  data_in     ,
    choose_mode =>choose_mode,

    pix_x        =>  pix_x     ,
    pix_y        =>   pix_y    ,
    data_index   =>   data_index    ,
    data_request =>  data_request     ,
    data_out     =>  data_out     ,
    sync_h       =>  sync_h     ,
    sync_v       =>  sync_v     
    );
    clk_25m_process :process
    begin
        clk_25m <= '0';
        wait for clk_25m_period/2;
        clk_25m <= '1';
        wait for clk_25m_period/2;
    end process;
    -- reset process definitions
    reset_process:process
    begin
        reset <= '1';
        for i in 1 to 10 loop
        wait until clk_25m='1';
        end loop;
        reset <='0';
        wait;
    end process;
   -- data_in process definitions
    data_in_process:process
    begin
        for i in 1 to 3 loop
        wait until clk_25m='1';
        end loop;
        if data_in = 307200-1 then
            data_in <= (others =>'0');
        else
            data_in <=data_in+1;
        end if;
        wait until clk_25m='1';
    end process; 
    

end Behavioral;


