----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/23 15:46:00
-- Design Name: 
-- Module Name: tb_i2c_com - Behavioral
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

entity tb_i2c_ctrl is
--  Port ( );
end tb_i2c_ctrl;

architecture Behavioral of tb_i2c_ctrl is
    component i2c_ctrl
    port (
        clock_i2c   : in  std_logic;      
        camera_rstn : in  std_logic;   
        ack         : out std_logic;            
        i2c_data    : in  std_logic_vector(31 downto 0);          
        start       : in  std_logic ;            
        tr_end      : out std_logic ;          
        i2c_sclk    : out std_logic ;       
        i2c_sdat    : inout std_logic
    );
    end component ;
    --Inputs
    signal clock : std_logic ;
    signal reset : std_logic ;
    signal start : std_logic ;
    signal i2c_data : std_logic_vector (31 downto 0) := "01111000011110000111100010101010";
    --outputs
    signal i2c_sclk : std_logic;
    signal i2c_sdat : std_logic;
    signal ack : std_logic;
    signal tr_end : std_logic;
    -- Clock period definitions
    constant clock_period : time := 50us;
begin
    uut_i2c_ctrl : i2c_ctrl 
        port map (
            clock_i2c => clock,
            camera_rstn => reset,
            start => start,
            i2c_data => i2c_data,
            ack =>ack,
            tr_end => tr_end,
            i2c_sclk=>i2c_sclk,
            i2c_sdat => i2c_sdat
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
        for i in 1 to 3 loop
        wait until clock='1';
        end loop;
        reset <='1';
        wait;
    end process;
    -- reset process definitions
    start_process:process
    begin
        start <= '0';
        for i in 1 to 5 loop
        wait until clock='1';
        end loop;
        start <='1';
        wait;
    end process;
end Behavioral;
