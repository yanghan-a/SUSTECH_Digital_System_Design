----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/05/23 20:42:55
-- Design Name: 
-- Module Name: ov5640_reg_cofig - Behavioral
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

entity ov5640_reg_config is
    Port ( clk_25m : in STD_LOGIC;
           camera_reset : in STD_LOGIC;
           initial_en : in STD_LOGIC;
           reg_conf_done : out STD_LOGIC;
           sccb_scl : out STD_LOGIC;
           sccb_sda : inout STD_LOGIC;
           clk_20k : out STD_LOGIC);
end ov5640_reg_config;

architecture Behavioral of ov5640_reg_config is
    component i2c_ctrl is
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
    end component i2c_ctrl;
    
    signal cnt_624 :std_logic_vector (9 downto 0);
    signal clk_20k_temp :STD_LOGIC :='0';
    signal reg_index :std_logic_vector (8 downto 0);
    
    signal config_step :std_logic_vector (1 downto 0);
    signal start :STD_LOGIC :='0';
    
    signal i2c_data :std_logic_vector (31 downto 0);
    signal reg_data :std_logic_vector (23 downto 0);
    
    signal ack:std_logic;
    signal tr_end_inner:std_logic;
    signal reg_config_finsh_inner:std_logic;
begin
    uut_i2c_ctrl: i2c_ctrl port map(
        clock_i2c   => clk_20k_temp,     
        camera_rstn =>initial_en, 
        ack         =>ack ,          
        i2c_data    =>i2c_data,      
        start       =>start,           
        tr_end      =>tr_end_inner ,        
        i2c_sclk   => sccb_scl,  
        i2c_sdat   => sccb_sda

);

clk_20k <= clk_20k_temp;
reg_conf_done<=reg_config_finsh_inner;


process (clk_25m, initial_en) is    
    begin
        if initial_en = '0' then
            cnt_624 <= (others=>'0');
        elsif clk_25m'event and clk_25m = '1' then
            if cnt_624 <624 then
                cnt_624 <= cnt_624 +1;
            else
                clk_20k_temp  <= not clk_20k_temp;
                cnt_624 <= (others=>'0');
            end if;
        end if;
    end process ;

process (clk_20k_temp, initial_en) is
    begin
        if initial_en = '0' then
           config_step<= (others=>'0');
           start<= '0';
           reg_index<= (others=>'0');
           reg_config_finsh_inner<= '0';
        elsif clk_20k_temp'event and clk_20k_temp = '1' then
            if(reg_config_finsh_inner='0') then
                if(unsigned(reg_index)<304) then
                    case (config_step)is
                        when "00"=>
                            i2c_data<=x"78" & reg_data;
                            start<='1';
                            config_step<="01";
                        when "01" =>
                             if(tr_end_inner='1') then
                                start<='0';
                                config_step<="10";
                              end if;
                        when  "10" =>
                                 reg_index <= std_logic_vector(unsigned(reg_index)+1);
                                 config_step<="00"; 
                        when others =>
                                null;
                    end case;    
                else
                  reg_config_finsh_inner<='1'; 
                end if;
            end if;
        end if;
    end process ;
    
process(reg_index)
    begin
    case to_integer(unsigned(reg_index)) is
        when 0 => reg_data<= X"310311";
        when 1  => reg_data <= x"300882";
        when 2  => reg_data <= x"300842";
        when 3  => reg_data <= x"310303";
        when 4  => reg_data <= x"3017FF";
        when 5  => reg_data <= x"3018FF";
        when 6  => reg_data <= x"30341A";
        when 7  => reg_data <= x"303713";
        when 8  => reg_data <= x"310801";
        when 9  => reg_data <= x"363036";
        when 10 => reg_data <= x"36310E";
        when 11 => reg_data <= x"3632E2";
        when 12 => reg_data <= x"363312";
        when 13 => reg_data <= x"3621E0";
        when 14 => reg_data <= x"3704A0";
        when 15 => reg_data <= x"37035A";
        when 16 => reg_data <= x"371578";
        when 17 => reg_data <= x"371701";
        when 18 => reg_data <= x"370B60";
        when 19 => reg_data <= x"37051A";
        when 20 => reg_data <= x"390502";
        when 21 => reg_data <= x"390610";
        when 22 => reg_data <= x"39010A";
        when 23 => reg_data <= x"373112";
        when 24 => reg_data <= x"360008";
        when 25 => reg_data <= x"360133";
        when 26 => reg_data <= x"302D60";
        when 27 => reg_data <= x"362052";
        when 28 => reg_data <= x"371B20";
        when 29 => reg_data <= x"471C50";
        when 30 => reg_data <= x"3A1343";
        when 31 => reg_data <= x"3A1800";
        when 32 => reg_data <= x"3A19F8";
        when 33 => reg_data <= x"363513";
        when 34 => reg_data <= x"363603";
        when 35 => reg_data <= x"363440";
        when 36 => reg_data <= x"362201";
        when 37 => reg_data <= x"3C0134";
        when 38 => reg_data <= x"3C0428";
        when 39 => reg_data <= x"3C0598";
        when 40 => reg_data <= x"3C0600";
        when 41 => reg_data <= x"3C0708";
        when 42 => reg_data <= x"3C0800";
        when 43 => reg_data <= x"3C091C";
        when 44 => reg_data <= x"3C0A9C";
        when 45 => reg_data <= x"3C0B40";
        
        --Ò²ÓëÍ¼Ïñ´óĞ¡ÓĞ¹Ø
        when 46 => reg_data <= x"381000";--16
        when 47 => reg_data <= x"381110";
        when 48 => reg_data <= x"381200";--6
        
        when 49 => reg_data <= x"370864";
        when 50 => reg_data <= x"400102";
        when 51 => reg_data <= x"40051A";
        when 52 => reg_data <= x"300000";
        when 53 => reg_data <= x"3004FF";
        when 54 => reg_data <= x"300E58";
        when 55 => reg_data <= x"302E00";
        
        --ISPÊä³öÄ£Ê½ÅäÖÃ¼Ä´æÆ÷
        when 56 => reg_data <= x"4300A1";--ÕâÀïÅäÖÃRGB¾ßÌåÄ£Ê½£¬ÕâÀïÑ¡Ôñ444Ä£Ê½
        when 57 => reg_data <= x"501F01";--ÕâÀïÅäÖÃÎªRGBÄ£Ê½£¬»¹ĞèÒªÅäÖÃ0x4300¼Ä´æÆ÷Ñ¡ÔñRGBµÄ¾ßÌåÄ£Ê½
        
        when 58 => reg_data <= x"440E00";
        when 59 => reg_data <= x"5000A7";
        when 60 => reg_data <= x"3A0F30";
        when 61 => reg_data <= x"3A1028";
        when 62 => reg_data <= x"3A1B30";
        when 63 => reg_data <= x"3A1E26";
        when 64 => reg_data <= x"3A1160";
        when 65 => reg_data <= x"3A1F14";
        when 66 => reg_data <= x"580023";
        when 67 => reg_data <= x"580114";
        when 68 => reg_data <= x"58020F";
        when 69 => reg_data <= x"58030F";
        when 70 => reg_data <= x"580412";
        when 71 => reg_data <= x"580526";
        when 72 => reg_data <= x"58060C";
        when 73 => reg_data <= x"580708";
        when 74 => reg_data <= x"580805";
        when 75 => reg_data <= x"580905";
        when 76 => reg_data <= x"580A08";
        when 77 => reg_data <= x"580B0D";
        when 78 => reg_data <= x"580C08";
        when 79 => reg_data <= x"580D03";
        when 80 => reg_data <= x"580E00";
        when 81 => reg_data <= x"580F00";
        when 82 => reg_data <= x"581003";
        when 83 => reg_data <= x"581109";
        when 84 => reg_data <= x"581207";
        when 85 => reg_data <= x"581303";
        when 86 => reg_data <= x"581400";
        when 87 => reg_data <= x"581501";
        when 88 => reg_data <= x"581603";
        when 89 => reg_data <= x"581708";
        when 90 => reg_data <= x"58180D";
        when 91 => reg_data <= x"581908";
        when 92 => reg_data <= x"581A05";
        when 93 => reg_data <= x"581B06";
        when 94 => reg_data <= x"581C08";
        when 95 => reg_data <= x"581D0E";
        when 96 => reg_data <= x"581E29";
        when 97 => reg_data <= x"581F17";
        when 98 => reg_data <= x"582011";
        when 99 => reg_data <= x"582111";
        when 100 => reg_data <= x"582215";
        when 101 => reg_data <= x"582328";
        when 102 => reg_data <= x"582446";
        when 103 => reg_data <= x"582526";
        when 104 => reg_data <= x"582608";
        when 105 => reg_data <= x"582726";
        when 106 => reg_data <= x"582864";
        when 107 => reg_data <= x"582926";
        when 108 => reg_data <= x"582A24";
        when 109 => reg_data <= x"582B22";
        when 110 => reg_data <= x"582C24";
        when 111 => reg_data <= x"582D24";
        when 112 => reg_data <= x"582E06";
        when 113 => reg_data <= x"582F22";
        when 114 => reg_data <= x"583040";
        when 115 => reg_data <= x"583142";
        when 116 => reg_data <= x"583224";
        when 117 => reg_data <= x"583326";
        when 118 => reg_data <= x"583424";
        when 119 => reg_data <= x"583522";
        when 120 => reg_data <= x"583622";
        when 121 => reg_data <= x"583726";
        when 122 => reg_data <= x"583844";
        when 123 => reg_data <= x"583924";
        when 124 => reg_data <= x"583A26";
        when 125 => reg_data <= x"583B28";
        when 126 => reg_data <= x"583C42";
        when 127 => reg_data <= x"583DCE";
        when 128 => reg_data <= x"5180FF";
        when 129 => reg_data <= x"5181F2";
        when 130 => reg_data <= x"518200";
        when 131 => reg_data <= x"518314";
        when 132 => reg_data <= x"518425";
        when 133 => reg_data <= x"518524";
        when 134 => reg_data <= x"518609";
        when 135 => reg_data <= x"518709";
        when 136 => reg_data <= x"518809";
        when 137 => reg_data <= x"518975";
        when 138 => reg_data <= x"518A54";
        when 139 => reg_data <= x"518BE0";
        when 140 => reg_data <= x"518CB2";
        when 141 => reg_data <= x"518D42";
        when 142 => reg_data <= x"518E3D";
        when 143 => reg_data <= x"518F56";
        when 144 => reg_data <= x"519046";
        when 145 => reg_data <= x"5191F8";
        when 146 => reg_data <= x"519204";
        when 147 => reg_data <= x"519370";
        when 148 => reg_data <= x"5194F0";
        when 149 => reg_data <= x"5195F0";
        when 150 => reg_data <= x"519603";
        when 151 => reg_data <= x"519701";
        when 152 => reg_data <= x"519804";
        when 153 => reg_data <= x"519912";
        when 154 => reg_data <= x"519A04";
        when 155 => reg_data <= x"519B00";
        when 156 => reg_data <= x"519C06";
        when 157 => reg_data <= x"519D82";
        when 158 => reg_data <= x"519E38";
        when 159 => reg_data <= x"548001";
        when 160 => reg_data <= x"548108";
        when 161 => reg_data <= x"548214";
        when 162 => reg_data <= x"548328";
        when 163 => reg_data <= x"548451";
        when 164 => reg_data <= x"548565";
        when 165 => reg_data <= x"548671";
        when 166 => reg_data <= x"54877D";
        when 167 => reg_data <= x"548887";
        when 168 => reg_data <= x"548991";
        when 169 => reg_data <= x"548A9A";
        when 170 => reg_data <= x"548BAA";
        when 171 => reg_data <= x"548CB8";
        when 172 => reg_data <= x"548DCD";
        when 173 => reg_data <= x"548EDD";
        when 174 => reg_data <= x"548FEA";
        when 175 => reg_data <= x"54901D";
        when 176 => reg_data <= x"53811E";
        when 177 => reg_data <= x"53825B";
        when 178 => reg_data <= x"538308";
        when 179 => reg_data <= x"53840A";
        when 180 => reg_data <= x"53857E";
        when 181 => reg_data <= x"538688";
        when 182 => reg_data <= x"53877C";
        when 183 => reg_data <= x"53886C";
        when 184 => reg_data <= x"538910";
        when 185 => reg_data <= x"538A01";
        when 186 => reg_data <= x"538B98";
        when 187 => reg_data <= x"558006";
        when 188 => reg_data <= x"558340";
        when 189 => reg_data <= x"558410";
        when 190 => reg_data <= x"558910";
        when 191 => reg_data <= x"558A00";
        when 192 => reg_data <= x"558BF8";
        when 193 => reg_data <= x"501D40";
        when 194 => reg_data <= x"530008";
        when 195 => reg_data <= x"530130";
        when 196 => reg_data <= x"530210";
        when 197 => reg_data <= x"530300";
        when 198 => reg_data <= x"530408";
        when 199 => reg_data <= x"530530";
        when 200 => reg_data <= x"530608";
        when 201 => reg_data <= x"530716";
        when 202 => reg_data <= x"530908";
        when 203 => reg_data <= x"530A30";
        when 204 => reg_data <= x"530B04";
        when 205 => reg_data <= x"530C06";
        when 206 => reg_data <= x"502500";
        when 207 => reg_data <= x"300802";
        
        
--        0x3035[7:4]ÏµÍ³Ê±ÖÓ·ÖÆµÆ÷¼õÂıËùÓĞÊ±ÖÓ
--        0x3035[3:0]MIPIµÄ±ÈÀı·ÖÆµÆ÷MIPI PCLK/SERCLK¿ÉÒÔ¼õÂı
--        0x3036[7:0]ËøÏà»·³Ë·¨Æ÷(4-252)ÔÚ4~127·¶Î§ÄÚ¿ÉÒÔÊÇÈÎÒâÕûÊı£¬ÔÚ128 ~ 252·¶Î§ÄÚÖ»ÄÜÊÇÅ¼Êı
        when 208 => reg_data <= x"303511";
        when 209 => reg_data <= x"303646";
        
        when 210 => reg_data <= x"3C0708";
        when 211 => reg_data <= x"382047";
        when 212 => reg_data <= x"382100";
        when 213 => reg_data <= x"381431";
        when 214 => reg_data <= x"381531";
        
        --3800-3814ÊÇÍ¼Ïñ´°¿ÚÏà¹ØµÄ¼Ä´æÆ÷
        when 215 => reg_data <= x"380000";
        when 216 => reg_data <= x"380100";
        when 217 => reg_data <= x"380200";
        when 218 => reg_data <= x"380304";
        
        when 219 => reg_data <= x"38040A";--2623
        when 220 => reg_data <= x"38053F";
        
        when 221 => reg_data <= x"380607";--1951
        when 222 => reg_data <= x"38079f";
        
        when 223 => reg_data <= x"380802";--Ë®Æ½Êä³ö¿í¶È£º¸ß8Î»£¬Ä¬ÈÏ0x0A  640
        when 224 => reg_data <= x"380980";--Ë®Æ½Êä³ö¿í¶È£ºµÍ8Î»£¬Ä¬ÈÏ0x20  640
        when 225 => reg_data <= x"380A01";--´¹Ö±Êä³ö¿í¶È£º¸ß8Î»£¬Ä¬ÈÏ0x07  480
        when 226 => reg_data <= x"380BE0";--´¹Ö±Êä³ö¿í¶È£ºµÍ8Î»£¬Ä¬ÈÏ0x98  480
        
        when 227 => reg_data <= x"380C07";--HTS 1896
        when 228 => reg_data <= x"380D68";
        when 229 => reg_data <= x"380E03";--VTS 984
        when 230 => reg_data <= x"380FD8";
        
        when 231 => reg_data <= x"381306";
        
        
        when 232 => reg_data <= x"361800";
        when 233 => reg_data <= x"361229";
        when 234 => reg_data <= x"370952";
        when 235 => reg_data <= x"370C03";
        when 236 => reg_data <= x"3A0217";
        when 237 => reg_data <= x"3A0310";
        when 238 => reg_data <= x"3A1417";
        when 239 => reg_data <= x"3A1510";
        when 240 => reg_data <= x"400402";
        when 241 => reg_data <= x"30021C";
        when 242 => reg_data <= x"3006C3";
        when 243 => reg_data <= x"471303";
        when 244 => reg_data <= x"440704";
        when 245 => reg_data <= x"460B35";
        when 246 => reg_data <= x"460C22";
        when 247 => reg_data <= x"483722";
        when 248 => reg_data <= x"382402";
        when 249 => reg_data <= x"5001A3";
        when 250 => reg_data <= x"350300";
        when others => reg_data <= x"000000";
    end case;
    end process; 
    
end Behavioral;
