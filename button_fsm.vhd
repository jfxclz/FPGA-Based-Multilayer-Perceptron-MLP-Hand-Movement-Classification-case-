----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 07.02.2025 21:21:55
-- Design Name:
-- Module Name: button_fsm - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity button_fsm is
    Port ( a : in STD_LOGIC;
           h : in STD_LOGIC;
           clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           a_adj : out STD_LOGIC;
           pre_en : out STD_LOGIC);
end button_fsm;

architecture Behavioral of button_fsm is

type states is (s0, s1, s2, s3);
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
                    if a = '0' then
                        current_state <= s0;
                    elsif h = '1' then
                        current_state <= s2;
                    end if;
                when s2 => current_state <= s3;
                when s3 =>
                    if a = '0' then
                       current_state <= s0;
                   end if;
                when others => current_state <= s0;
            end case;
        end if;
    end process;

    output_logic: process(current_state)
    begin
        case current_state is
            when s1 => pre_en <= '1'; a_adj <= '0';
            when s2 => pre_en <= '0'; a_adj <= '1';
            when others => pre_en <= '0'; a_adj <= '0';
        end case;
    end process;
end Behavioral;
