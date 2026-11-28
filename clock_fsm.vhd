----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 14.02.2025 14:17:00
-- Design Name:
-- Module Name: clock_fsm - Behavioral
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

entity clock_fsm is
Port ( a : in STD_LOGIC;
       clk : in STD_LOGIC;
       rst : in STD_LOGIC;
       clk_out : out STD_LOGIC);
end clock_fsm;

architecture Behavioral of clock_fsm is

type states is (s0, s1);
signal current_state: states;
begin
    state_transition: process(clk, rst)
    begin
        if rst = '1' then
            current_state <= s0;
        elsif rising_edge(clk) then
            case current_state is
                when s0 =>
                    if a = '1' then
                        current_state <= s1;
                    end if;
                when s1 =>
                    if a = '1' then
                        current_state <= s0;
                    end if;
                when others => current_state <= s0;
            end case;
        end if;
    end process;

    output_logic: process(current_state)
    begin
        case current_state is
            when s1 => clk_out <= '1';
            when others => clk_out <= '0';
        end case;
    end process;
end Behavioral;
