library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity output_register_bank is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           ld : in STD_LOGIC;
           add : in STD_LOGIC_VECTOR (6 downto 0);
           d : in STD_LOGIC_VECTOR (15 downto 0);
           r0 : out STD_LOGIC_VECTOR (15 downto 0);
           r1 : out STD_LOGIC_VECTOR (15 downto 0);
           r2 : out STD_LOGIC_VECTOR (15 downto 0);
           r3 : out STD_LOGIC_VECTOR (15 downto 0);
           r4 : out STD_LOGIC_VECTOR (15 downto 0);
           r5 : out STD_LOGIC_VECTOR (15 downto 0);
           r6 : out STD_LOGIC_VECTOR (15 downto 0);
           r7 : out STD_LOGIC_VECTOR (15 downto 0);
           r8 : out STD_LOGIC_VECTOR (15 downto 0);
           r9 : out STD_LOGIC_VECTOR (15 downto 0)
           );
end output_register_bank;

architecture Behavioral of output_register_bank is

--type reg_array is array (0 to 99) of STD_LOGIC_VECTOR(15 downto 0);
--signal registers : reg_array;




begin

--process(clk)
--begin
--    if rising_edge(clk) then
--        if (addr < "1100100") then  -- "1100100" represents 100 in decimal
--            registers(to_integer(unsigned(addr))) <= d;
--        end if;
--    end if;
--end process;

    mem: process(clk, rst)
    begin
        if rst = '1' then
            r0 <= (others => '0');
            r1 <= (others => '0');
            r2 <= (others => '0');
            r3 <= (others => '0');
            r4 <= (others => '0');
            r5 <= (others => '0');
            r6 <= (others => '0');
            r7 <= (others => '0');
            r8 <= (others => '0');
            r9 <= (others => '0');

        elsif rising_edge(clk) then
            if ld = '1' then
                case add is
                    when "0000000"  => r0  <= d;
                    when "0000001"  => r1  <= d;
                    when "0000010"  => r2  <= d;
                    when "0000011"  => r3  <= d;
                    when "0000100"  => r4  <= d;
                    when "0000101"  => r5  <= d;
                    when "0000110"  => r6  <= d;
                    when "0000111"  => r7  <= d;
                    when "0001000"  => r8  <= d;
                    when "0001001"  => r9  <= d;
                    when others     => null; 
                end case;
             end if;   
        end if;
    end process;

end Behavioral;
