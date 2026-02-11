----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/23 15:05:22
-- Design Name: 
-- Module Name: tb_reg_config - Behavioral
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

entity tb_ov5640_reg_config is
--  Port ( );
end tb_ov5640_reg_config;

architecture Behavioral of tb_ov5640_reg_config is
    component ov5640_reg_config
    Port ( clk_25m : in STD_LOGIC;
           camera_reset : in STD_LOGIC;
           initial_en : in STD_LOGIC;
           reg_conf_done : out STD_LOGIC;
           sccb_scl : out STD_LOGIC;
           sccb_sda : inout STD_LOGIC;
           clk_20k : out STD_LOGIC);
    end component ;
    --Inputs
    signal clock : std_logic ;
    signal reset : std_logic ;
    signal initial_en : std_logic := '0' ;
    --outputs
    signal i2c_sclk : std_logic;
    signal i2c_sdat : std_logic;
    signal clock_20k : std_logic;
    signal reg_conf_done : std_logic;
    -- Clock period definitions
    constant clock_period : time := 40ns;
begin
    uut_reg_config : ov5640_reg_config 
        port map (
            clk_25M => clock,
            camera_reset => reset,
            reg_conf_done=>reg_conf_done,
            initial_en =>initial_en,
            sccb_scl=>i2c_sclk,
            clk_20k => clock_20k,
            sccb_sda => i2c_sdat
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
        reset <= '0';
        for i in 1 to 100 loop
        wait until clock='1';
        end loop;
        reset <='1';
        wait;
    end process;
    -- initial_en process definitions
   initial_en_process:process
    begin
        initial_en <= '0';
        for i in 1 to 100 loop
        wait until clock='1';
        end loop;
        initial_en <='1';
        wait;
    end process;    
end Behavioral;
