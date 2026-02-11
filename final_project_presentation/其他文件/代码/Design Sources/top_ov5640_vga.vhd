----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/23 18:33:40
-- Design Name: 
-- Module Name: ov5640_vga - Behavioral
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

entity top_ov5640_vga is
    Port ( sys_clock : in STD_LOGIC;
           sys_rst : in STD_LOGIC;
           
           choose_mode : in STD_LOGIC;--更改开场模式还是显示视频模式
           
           ov5640_pclk : in STD_LOGIC;
           ov5640_vsync : in STD_LOGIC;
           ov5640_href : in STD_LOGIC;
           ov5640_data_in : in STD_LOGIC_VECTOR (7 downto 0);
           sccb_scl : out STD_LOGIC;
           sccb_sda : inout STD_LOGIC;
           ov5640_pwdn : out STD_LOGIC;
           ov5640_reset : out STD_LOGIC;
           cfg_done : out STD_LOGIC;
           ov5640_xclk : out STD_LOGIC;
           rgb_vga : out STD_LOGIC_VECTOR (11 downto 0);
           hsync : out STD_LOGIC;
           vsync : out STD_LOGIC;
           pix_y_led: out STD_LOGIC_VECTOR (11 downto 0));
end top_ov5640_vga;

architecture Behavioral of top_ov5640_vga is
    component clk_wiz_0
    port
     (-- Clock in ports
      -- Clock out ports
      clk_out_24          : out    std_logic;
      clk_out_25          : out    std_logic;
      clk_out_50          : out    std_logic;
      -- Status and control signals
      reset             : in     std_logic;
      locked            : out    std_logic;
      clk_in1           : in     std_logic
     );
    end component;
    signal clk_out_24 :std_logic ;
    signal clk_out_25 :std_logic ;
    signal clk_out_50 :std_logic ;
    signal locked :std_logic ;
    
    signal new_reset :std_logic ;
    COMPONENT top_ov5640
    Port ( sys_rst           : in STD_LOGIC;
           clk_25m           : in STD_LOGIC;
           clk_50m           : in STD_LOGIC;
           ov5640_pclk      : in STD_LOGIC;
           ov5640_vsync     : in STD_LOGIC;
           ov5640_href      : in STD_LOGIC;
           ov5640_data_in     : in STD_LOGIC_VECTOR (7 downto 0);
           ov5640_wr_en      : out STD_LOGIC;
           ov5640_wr_addr     : out STD_LOGIC_VECTOR (18 downto 0);
           ov5640_data_out      : out STD_LOGIC_VECTOR (11 downto 0);
           
           ov5640_pwdn          : out STD_LOGIC;
           ov5640_reset         : out STD_LOGIC;
           
           cfg_done              : out STD_LOGIC;
           sccb_scl                  : out STD_LOGIC;
           sccb_sda              : inout STD_LOGIC);
    END COMPONENT;
    
    
    signal ov5640_wr_en:STD_LOGIC;
    signal ov5640_wr_addr:STD_LOGIC_VECTOR (18 downto 0);
    signal ov5640_data_out:STD_LOGIC_VECTOR (11 downto 0);
    
    
    COMPONENT vga_control
    Port ( clk_25m     : in STD_LOGIC;
           reset       : in STD_LOGIC;
           data_in      : in STD_LOGIC_VECTOR (11 downto 0);
           choose_mode : in STD_LOGIC;
           pix_x         : out STD_LOGIC_VECTOR (11 downto 0);
           pix_y         : out STD_LOGIC_VECTOR (11 downto 0);
           data_index    : out STD_LOGIC_VECTOR (18 downto 0);
           data_request   : out STD_LOGIC;
           data_out       :   out STD_LOGIC_VECTOR (11 downto 0);
           sync_h           :    out STD_LOGIC;
           sync_v          :    out STD_LOGIC);
    END COMPONENT;
    
    signal data_request:STD_LOGIC;
    signal data_in :STD_LOGIC_VECTOR (11 downto 0);
    signal data_index :STD_LOGIC_VECTOR (18 downto 0);
    signal pix_x_tem: STD_LOGIC_VECTOR (11 downto 0);
    signal pix_y_tem: STD_LOGIC_VECTOR (11 downto 0);
    
    
    component top_memory
    Port ( wr_clk   : in STD_LOGIC;
           rd_clk   : in STD_LOGIC;
           sys_rst  : in STD_LOGIC;
           wr_data  : in STD_LOGIC_VECTOR (11 downto 0);
           wr_addr  : in STD_LOGIC_VECTOR (18 downto 0);
           wr_en    : in STD_LOGIC;
           rd_addr  : in STD_LOGIC_VECTOR (18 downto 0);
           rd_en     : in STD_LOGIC;
           rd_data  : out STD_LOGIC_VECTOR (11 downto 0));
    end component ;
begin
    new_reset<= sys_rst or (not locked);
    ov5640_xclk <=clk_out_24;
    pix_y_led<= pix_y_tem;
    uut_clk_wiz_0 : clk_wiz_0           
       port map ( 
      -- Clock out ports  
       clk_out_24 => clk_out_24,
       clk_out_25 => clk_out_25,
       clk_out_50 => clk_out_50,
      -- Status and control signals                
       reset => sys_rst,
       locked => locked,
       -- Clock in ports
       clk_in1 => sys_clock
     );
     uut_top_ov5640 :top_ov5640             
     port map(                              
     sys_rst                                =>new_reset,
     clk_25m                                =>clk_out_25,
     clk_50m                                =>clk_out_50,
     ov5640_pclk                            =>ov5640_pclk,
     ov5640_vsync                           =>ov5640_vsync,
     ov5640_href                            =>ov5640_href,
     ov5640_data_in                         =>ov5640_data_in,
     ov5640_wr_en                           =>ov5640_wr_en,
     ov5640_wr_addr                         =>ov5640_wr_addr,
     ov5640_data_out                        =>ov5640_data_out,                                    
     ov5640_pwdn                            =>ov5640_pwdn,
     ov5640_reset                           =>ov5640_reset,                                      
     cfg_done                               =>cfg_done,
     sccb_scl                               =>sccb_scl,
     sccb_sda                               =>sccb_sda
     );                                     
     uut_top_memory:top_memory              
     port map(                              
      wr_clk                          =>    ov5640_pclk,
      rd_clk                          =>    clk_out_25,
      sys_rst                         =>    new_reset,
      wr_data                         =>    ov5640_data_out,
      wr_addr                         =>    ov5640_wr_addr,
      wr_en                           =>    ov5640_wr_en,
      rd_addr                         =>    data_index,
      rd_en                           =>    data_request,
      rd_data                         =>    data_in
     );                              
     uut_vga_control :vga_control
     port map(
     clk_25m            =>clk_out_25,
     reset              =>new_reset,
     data_in            =>data_in,
     choose_mode        =>choose_mode,
     pix_x              =>pix_x_tem,
     pix_y              =>pix_y_tem,
     data_index         =>data_index,
     data_request       =>data_request,
     data_out           =>rgb_vga,
     sync_h             =>hsync,
     sync_v             =>vsync
     );
  
  
end Behavioral;
