----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 10.01.2025 22:22:43
-- Design Name:
-- Module Name: mul - Behavioral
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

entity mul is
    generic ( n : integer := 16;
              m : integer := 16);

    Port ( a : in STD_LOGIC_VECTOR (n-1 downto 0);
           b : in STD_LOGIC_VECTOR (m-1 downto 0);
           p : out STD_LOGIC_VECTOR (m+n-1 downto 0));
end mul;

architecture Behavioral of mul is

begin
    p <= std_logic_vector (signed(a) * signed(b));

end Behavioral;
