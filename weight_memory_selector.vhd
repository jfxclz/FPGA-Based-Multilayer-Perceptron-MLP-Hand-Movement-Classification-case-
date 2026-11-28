----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 11.02.2025 16:42:22
-- Design Name:
-- Module Name: weight_memory_selector - Behavioral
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

entity weight_memory_selector is
    Port ( selection : in STD_LOGIC_VECTOR (1 downto 0);
           count_in : in STD_LOGIC_VECTOR (6 downto 0);
           count_out : out STD_LOGIC_VECTOR (7 downto 0));
end weight_memory_selector;

architecture Behavioral of weight_memory_selector is

begin
    selection_process: process(selection, count_in)
    begin
        if selection = "01" then
            count_out <= std_logic_vector(unsigned('0'&count_in) + 100);
        elsif selection = "10" then
            count_out <= std_logic_vector(unsigned('0'&count_in) + 200);
        else
            count_out <= '0'&count_in;
        end if;
    end process;

end Behavioral;
