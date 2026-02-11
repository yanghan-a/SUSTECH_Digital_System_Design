----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/23 18:48:48
-- Design Name: 
-- Module Name: top_ov5640 - Behavioral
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

entity top_ov5640 is
    Port ( sys_rst : in STD_LOGIC;
           clk_25m : in STD_LOGIC;
           clk_50m : in STD_LOGIC;
           ov5640_pclk : in STD_LOGIC;
           ov5640_vsync : in STD_LOGIC;
           ov5640_href : in STD_LOGIC;
           ov5640_data_in : in STD_LOGIC_VECTOR (7 downto 0);
           ov5640_wr_en : out STD_LOGIC;
           ov5640_wr_addr : out STD_LOGIC_VECTOR (18 downto 0);
           ov5640_data_out : out STD_LOGIC_VECTOR (11 downto 0);
           
           ov5640_pwdn : out STD_LOGIC;
           ov5640_reset : out STD_LOGIC;
           
           cfg_done : out STD_LOGIC;
           sccb_scl : out STD_LOGIC;
           sccb_sda : inout STD_LOGIC);
end top_ov5640;

architecture Behavioral of top_ov5640 is
    component power_ctrl is
    Port ( clock_50m : in STD_LOGIC;--50MHz
           sys_reset : in STD_LOGIC;
           ov5640_reset : out STD_LOGIC;
           ov5640_pwdn : out STD_LOGIC;
           power_done : out STD_LOGIC);
    end component;
    signal power_done: std_logic ;
    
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
    signal data_start:std_logic ;  
    signal cfg_done_temp:std_logic ;  
    component ov5640_reg_config is
    Port ( clk_25m : in STD_LOGIC;
           camera_reset : in STD_LOGIC;
           initial_en : in STD_LOGIC;
           reg_conf_done : out STD_LOGIC;
           sccb_scl : out STD_LOGIC;
           sccb_sda : inout STD_LOGIC;
           clk_20k : out STD_LOGIC);
    end component;
    
    signal clk_20k: std_logic ;
begin
    cfg_done <= cfg_done_temp;
    data_start <=  not cfg_done_temp;
    uut_power_ctrl :power_ctrl 
    port map(
            clock_50m   =>clk_50m,
            sys_reset    =>sys_rst,
            ov5640_reset    =>ov5640_reset,
            ov5640_pwdn    =>ov5640_pwdn,
            power_done     =>power_done
            );
    uut_ov5640_data :ov5640_data 
    port map(
            ov5640_pclk   =>ov5640_pclk,
            reset    =>data_start,
            ov5640_vs    =>ov5640_vsync,
            ov5640_href    =>ov5640_href,
            ov5640_data_in    =>ov5640_data_in,
            ov5640_wr_addr    =>ov5640_wr_addr,
            ov5640_wr_en    =>ov5640_wr_en,
            ov5640_data_out    =>ov5640_data_out    
            );
    uut_ov5640_reg_config :ov5640_reg_config 
    port map(
            clk_25m   =>clk_25m,
            camera_reset    =>sys_rst,
            initial_en    =>power_done,
            reg_conf_done    =>cfg_done_temp,
            sccb_scl    =>sccb_scl,
            sccb_sda    =>sccb_sda,
            clk_20k    =>clk_20k 
            );
end Behavioral;
