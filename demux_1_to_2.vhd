library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity demux_1_to_2 is
    generic(n: integer:= 32;
            m: integer:= 1);

    Port ( e : in STD_LOGIC_VECTOR (n-1 downto 0);
           sel : in STD_LOGIC;
           s1 : out STD_LOGIC_VECTOR (n-1 downto 0);
           s2 : out STD_LOGIC_VECTOR (n-1 downto 0));
end demux_1_to_2;

architecture Behavioral of demux_1_to_2 is

begin
    demux: process(e,sel)
    begin
        if sel = '0' then
            s1<=e; s2<=(others => '0');
        else 
            s1<=(others => '0'); s2<=e;
        end if;
    end process;



end Behavioral;
