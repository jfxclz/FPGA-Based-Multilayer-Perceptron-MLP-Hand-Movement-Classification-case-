library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity flag_counter is
     Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           inc : in STD_LOGIC;
           clr : in STD_LOGIC;
           n_10 : out STD_LOGIC;
           n_100 : out STD_LOGIC;
           count : out STD_LOGIC_VECTOR (6 downto 0));
end flag_counter;

architecture Behavioral of flag_counter is
    signal count_int: STD_LOGIC_VECTOR (6 downto 0);
begin
    mem: process(clk, rst, count_int)
    begin
        if rst = '1' then
            count_int <= (others => '0');
        elsif rising_edge(clk) then
            if clr = '1' then
                count_int <= (others => '0');
            elsif inc = '1' then
                count_int <= std_logic_vector (unsigned(count_int) + 1);
            end if;
        end if;

        if( unsigned(count_int) = 9) then
            n_10<='1';
        else
            n_10<='0';
        end if;

        if( unsigned(count_int) = 99) then
            n_100<='1';
        else
            n_100<='0';
        end if;
    end process;
    count <= count_int;

end Behavioral;
