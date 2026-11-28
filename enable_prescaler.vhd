
----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 07.02.2025 21:21:55
-- Design Name:
-- Module Name: enable_prescaler - Behavioral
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

entity enable_prescaler is
    generic (
        n   : integer := 17;
        lim : integer := 99999
    );
    Port (
        h   : out STD_LOGIC;
        clk : in  STD_LOGIC;
        en  : in  STD_LOGIC;
        rst : in  STD_LOGIC
    );
end enable_prescaler;

architecture Behavioral of enable_prescaler is
    signal count_int : STD_LOGIC_VECTOR(n-1 downto 0);
begin

    counter_process: process(clk, rst)
    begin
        if rst = '1' then
            count_int <= (others => '0');
            h <= '0';

        elsif rising_edge(clk) then
            if en = '1' then
                count_int <= std_logic_vector(unsigned(count_int) + 1);
                h <= '0';

                if (unsigned(count_int) = lim) then
                    count_int <= (others => '0');
                    h <= '1';
                end if;

            else
                count_int <= (others => '0');
                h <= '0';
            end if;
        end if;
    end process;

end Behavioral;
