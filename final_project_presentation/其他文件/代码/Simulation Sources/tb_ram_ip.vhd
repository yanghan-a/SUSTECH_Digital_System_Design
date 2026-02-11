----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/18 14:35:17
-- Design Name: 
-- Module Name: tb_ram_ip - Behavioral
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
use IEEE.NUMERIC_STD.ALL;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_ram_ip is
--  Port ( );
end tb_ram_ip;

architecture Behavioral of tb_ram_ip is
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
    
    --Inputs
    signal clock : std_logic ;
    signal reset : std_logic ;
    signal wr_en : STD_LOGIC_VECTOR(0 DOWNTO 0) :="1";
    signal rd_en : std_logic :='0' ;
    signal addra : STD_LOGIC_VECTOR(18 DOWNTO 0):= std_logic_vector(to_unsigned(0, 19));
    signal dina  : STD_LOGIC_VECTOR(11 DOWNTO 0) :=std_logic_vector(to_unsigned(0, 12));
    signal addrb : STD_LOGIC_VECTOR(18 DOWNTO 0):=std_logic_vector(to_unsigned(0, 19));
    --Outputs

    signal data_out : STD_LOGIC_VECTOR (11 downto 0);

    -- Clock period definitions
    constant clock_period : time := 10ns;
begin
    uut_blk_mem_gen_0:blk_mem_gen_0 
        port map(
            clka =>clock    ,
            wea  =>wr_en    ,
            addra=>addra    ,
            dina =>dina     ,
            clkb =>clock    ,
            enb => rd_en    ,
            addrb=>addrb    ,
            doutb=>data_out 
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
        for i in 1 to 5 loop
        wait until clock='1';
        end loop;
        reset <='0';
        wait;
    end process;
    -- 读使能信号
    rd_en_process:process
    begin
        wait for 500ns;
        wait until clock='1';
        rd_en <= '1';
        wait until clock='1';
        rd_en <= '0';
    end process;
    -- 读地址信号
    addrb_process:process
    begin
        wait for 20ns;
        for i in 1 to 1000 loop
        wait until clock='1';
        addrb <= addrb +1;
        end loop;
    end process;
    -- 输入数据信号
    dina_process:process
    begin
        for i in 1 to 1000 loop
        wait until clock='1';
        dina <= dina +1;
        end loop;
    end process;
    -- 写地址信号
    addra_process:process
    begin   
        for i in 1 to 1000 loop
        wait until clock='1';
        addra <= addra +1;
        end loop;
    end process;
end Behavioral;
