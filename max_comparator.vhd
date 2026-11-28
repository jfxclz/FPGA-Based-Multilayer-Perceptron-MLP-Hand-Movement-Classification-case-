----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 31.01.2025 14:34:46
-- Design Name:
-- Module Name: max_comparator - Behavioral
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

entity max_comparator is
    Port ( a : in STD_LOGIC_VECTOR (15 downto 0);
           b : in STD_LOGIC_VECTOR (15 downto 0);
           c : out STD_LOGIC_VECTOR (15 downto 0));
end max_comparator;

architecture Behavioral of max_comparator is

begin

    mayor_menor: process(a,b)
    begin
        if signed(a) >= signed(b) then
            c <= a;
        else
            c <= b;
        end if;
    end process;

end Behavioral;
