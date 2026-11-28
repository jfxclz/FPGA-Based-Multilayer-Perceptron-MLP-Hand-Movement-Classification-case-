----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 10.01.2025 22:22:43
-- Design Name:
-- Module Name: mux_2_to_1 - Behavioral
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

entity mux_2_to_1 is
    Port ( a : in STD_LOGIC_VECTOR (15 downto 0);
           b : in STD_LOGIC_VECTOR (15 downto 0);
           sel : in STD_LOGIC;
           s : out STD_LOGIC_VECTOR (15 downto 0));
end mux_2_to_1;

architecture Behavioral of mux_2_to_1 is

begin

--s <= (a and not sel ) or ( b and sel);

 mux: process(a,b,sel)
    begin
        s <= a;
        if sel = '1' then
            s <= b;
        end if;
    end process;

end Behavioral;
