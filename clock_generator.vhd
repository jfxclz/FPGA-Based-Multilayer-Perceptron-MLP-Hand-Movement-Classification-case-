
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clock_generator is
    generic (
        n   : integer := 27;
        lim : integer := 124999999
    );
    Port (
        clk     : in  STD_LOGIC;
        rst     : in  STD_LOGIC;
        clk_out : out STD_LOGIC
    );
end clock_generator;

architecture Behavioral of clock_generator is

    signal count_int : unsigned(n-1 downto 0) := (others => '0');
    signal clk_div   : STD_LOGIC := '0';

begin

    process(clk, rst)
    begin
        if rst = '1' then
            count_int <= (others => '0');
            clk_div   <= '0';

        elsif rising_edge(clk) then

            if count_int = to_unsigned(lim, n) then
                count_int <= (others => '0');
                clk_div   <= not clk_div;
            else
                count_int <= count_int + 1;
            end if;

        end if;
    end process;

    clk_out <= clk_div;
end Behavioral;
