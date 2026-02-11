library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use ieee.std_logic_unsigned.all;

entity i2c_ctrl is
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
end entity i2c_ctrl;

architecture behavioral of i2c_ctrl is

    signal cyc_count      : std_logic_vector(5 downto 0):="000000";
    signal reg_sdat       : std_logic;
    signal sclk           : std_logic;
    signal ack1, ack2, ack3 : std_logic;
    signal tr_end_iner    : std_logic;

    signal temp :std_logic ;
begin
--    cout_out<=cyc_count;
    ack <= ack1 or ack2 or ack3;
    temp <= not clock_i2c when ((unsigned(cyc_count) >= 4) and (unsigned(cyc_count) <= 39)) else '0';
    i2c_sclk <= sclk or temp; 
    i2c_sdat <= 'Z' when reg_sdat= 'Z' else reg_sdat;

    process (clock_i2c, camera_rstn)
    begin
        if camera_rstn = '0' then
            cyc_count <= (others => '0');
        elsif rising_edge(clock_i2c) then
            if start = '0' then
                cyc_count <= (others => '0');
            elsif unsigned(cyc_count) < 63 then
                cyc_count <= cyc_count + 1;
            end if;
        end if;
    end process;

    process (clock_i2c, camera_rstn)
    begin
        if camera_rstn = '0' then
            tr_end <= '0';
            ack1 <= '1';
            ack2 <= '1';
            ack3 <= '1';
            sclk <= '1';
            reg_sdat <= '1';
        elsif rising_edge(clock_i2c) then
            case to_integer(unsigned(cyc_count))is
                when 0 =>
                    ack1 <= '1'; ack2 <= '1'; ack3 <= '1'; tr_end <= '0'; sclk <= '1'; reg_sdat <= '1';
                when 1 =>
                    reg_sdat <= '0';
                when 2 =>
                    sclk <= '0';
                when 3 =>
                    reg_sdat <= i2c_data(31);
                when 4 =>
                    reg_sdat <= i2c_data(30);
                when 5 =>
                    reg_sdat <= i2c_data(29);
                when 6 =>
                    reg_sdat <= i2c_data(28);
                when 7 =>
                    reg_sdat <= i2c_data(27);
                when 8 =>
                    reg_sdat <= i2c_data(26);
                when 9 =>
                    reg_sdat <= i2c_data(25);
                when 10 =>
                    reg_sdat <= i2c_data(24);
                when 11 =>
                    reg_sdat <= 'Z';
                when 12 =>
                    reg_sdat <= i2c_data(23); ack1 <= i2c_sdat;
                when 13 =>
                    reg_sdat <= i2c_data(22);
                when 14 =>
                    reg_sdat <= i2c_data(21);
                when 15  =>
                    reg_sdat <= i2c_data(20);
                when 16  =>
                    reg_sdat <= i2c_data(19);
                when 17  =>
                    reg_sdat <= i2c_data(18);
                when 18  =>
                    reg_sdat <= i2c_data(17);
                when 19  =>
                    reg_sdat <= i2c_data(16);
                when 20  =>
                    reg_sdat <= 'Z';
                when 21  =>
                    reg_sdat <= i2c_data(15); ack1 <= i2c_sdat;
                when 22  =>
                    reg_sdat <= i2c_data(14);
                when 23  =>
                    reg_sdat <= i2c_data(13);
                when 24  =>
                    reg_sdat <= i2c_data(12);
                when 25  =>
                    reg_sdat <= i2c_data(11);
                when  26  =>
                    reg_sdat <= i2c_data(10);
                when  27  =>
                    reg_sdat <= i2c_data(9);
                when  28  =>
                    reg_sdat <= i2c_data(8);
                when  29  =>
                    reg_sdat <= 'Z';
                when  30  =>
                    reg_sdat <= i2c_data(7); ack2 <= i2c_sdat;
                when  31  =>
                    reg_sdat <= i2c_data(6);
                when  32  =>
                    reg_sdat <= i2c_data(5);
                when  33  =>
                    reg_sdat <= i2c_data(4);
                when  34  =>
                    reg_sdat <= i2c_data(3);
                when  35  =>
                    reg_sdat <= i2c_data(2);
                when  36  =>
                    reg_sdat <= i2c_data(1);
                when  37  =>
                    reg_sdat <= i2c_data(0);
                when  38  =>
                    reg_sdat <= 'Z';
                when  39  =>
                    ack3 <= i2c_sdat; sclk <= '0'; reg_sdat <= '0';
                when  40  =>
                    sclk <= '1';
                when  41  =>
                    reg_sdat <= '1'; tr_end <= '1';
                when others =>
                    null;
            end case;
        end if;
    end process;

end architecture behavioral;
