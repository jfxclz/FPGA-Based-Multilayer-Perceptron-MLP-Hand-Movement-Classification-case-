----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 31.01.2025 20:37:59
-- Design Name: register_bank
-- Module Name: register_bank - Behavioral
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

entity register_bank is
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
           r9 : out STD_LOGIC_VECTOR (15 downto 0);
           r10 : out STD_LOGIC_VECTOR (15 downto 0);
           r11 : out STD_LOGIC_VECTOR (15 downto 0);
           r12 : out STD_LOGIC_VECTOR (15 downto 0);
           r13 : out STD_LOGIC_VECTOR (15 downto 0);
           r14 : out STD_LOGIC_VECTOR (15 downto 0);
           r15 : out STD_LOGIC_VECTOR (15 downto 0);
           r16 : out STD_LOGIC_VECTOR (15 downto 0);
           r17 : out STD_LOGIC_VECTOR (15 downto 0);
           r18 : out STD_LOGIC_VECTOR (15 downto 0);
           r19 : out STD_LOGIC_VECTOR (15 downto 0);
           r20 : out STD_LOGIC_VECTOR (15 downto 0);
           r21 : out STD_LOGIC_VECTOR (15 downto 0);
           r22 : out STD_LOGIC_VECTOR (15 downto 0);
           r23 : out STD_LOGIC_VECTOR (15 downto 0);
           r24 : out STD_LOGIC_VECTOR (15 downto 0);
           r25 : out STD_LOGIC_VECTOR (15 downto 0);
           r26 : out STD_LOGIC_VECTOR (15 downto 0);
           r27 : out STD_LOGIC_VECTOR (15 downto 0);
           r28 : out STD_LOGIC_VECTOR (15 downto 0);
           r29 : out STD_LOGIC_VECTOR (15 downto 0);
           r30 : out STD_LOGIC_VECTOR (15 downto 0);
           r31 : out STD_LOGIC_VECTOR (15 downto 0);
           r32 : out STD_LOGIC_VECTOR (15 downto 0);
           r33 : out STD_LOGIC_VECTOR (15 downto 0);
           r34 : out STD_LOGIC_VECTOR (15 downto 0);
           r35 : out STD_LOGIC_VECTOR (15 downto 0);
           r36 : out STD_LOGIC_VECTOR (15 downto 0);
           r37 : out STD_LOGIC_VECTOR (15 downto 0);
           r38 : out STD_LOGIC_VECTOR (15 downto 0);
           r39 : out STD_LOGIC_VECTOR (15 downto 0);
           r40 : out STD_LOGIC_VECTOR (15 downto 0);
           r41 : out STD_LOGIC_VECTOR (15 downto 0);
           r42 : out STD_LOGIC_VECTOR (15 downto 0);
           r43 : out STD_LOGIC_VECTOR (15 downto 0);
           r44 : out STD_LOGIC_VECTOR (15 downto 0);
           r45 : out STD_LOGIC_VECTOR (15 downto 0);
           r46 : out STD_LOGIC_VECTOR (15 downto 0);
           r47 : out STD_LOGIC_VECTOR (15 downto 0);
           r48 : out STD_LOGIC_VECTOR (15 downto 0);
           r49 : out STD_LOGIC_VECTOR (15 downto 0);
           r50 : out STD_LOGIC_VECTOR (15 downto 0);
           r51 : out STD_LOGIC_VECTOR (15 downto 0);
           r52 : out STD_LOGIC_VECTOR (15 downto 0);
           r53 : out STD_LOGIC_VECTOR (15 downto 0);
           r54 : out STD_LOGIC_VECTOR (15 downto 0);
           r55 : out STD_LOGIC_VECTOR (15 downto 0);
           r56 : out STD_LOGIC_VECTOR (15 downto 0);
           r57 : out STD_LOGIC_VECTOR (15 downto 0);
           r58 : out STD_LOGIC_VECTOR (15 downto 0);
           r59 : out STD_LOGIC_VECTOR (15 downto 0);
           r60 : out STD_LOGIC_VECTOR (15 downto 0);
           r61 : out STD_LOGIC_VECTOR (15 downto 0);
           r62 : out STD_LOGIC_VECTOR (15 downto 0);
           r63 : out STD_LOGIC_VECTOR (15 downto 0);
           r64 : out STD_LOGIC_VECTOR (15 downto 0);
           r65 : out STD_LOGIC_VECTOR (15 downto 0);
           r66 : out STD_LOGIC_VECTOR (15 downto 0);
           r67 : out STD_LOGIC_VECTOR (15 downto 0);
           r68 : out STD_LOGIC_VECTOR (15 downto 0);
           r69 : out STD_LOGIC_VECTOR (15 downto 0);
           r70 : out STD_LOGIC_VECTOR (15 downto 0);
           r71 : out STD_LOGIC_VECTOR (15 downto 0);
           r72 : out STD_LOGIC_VECTOR (15 downto 0);
           r73 : out STD_LOGIC_VECTOR (15 downto 0);
           r74 : out STD_LOGIC_VECTOR (15 downto 0);
           r75 : out STD_LOGIC_VECTOR (15 downto 0);
           r76 : out STD_LOGIC_VECTOR (15 downto 0);
           r77 : out STD_LOGIC_VECTOR (15 downto 0);
           r78 : out STD_LOGIC_VECTOR (15 downto 0);
           r79 : out STD_LOGIC_VECTOR (15 downto 0);
           r80 : out STD_LOGIC_VECTOR (15 downto 0);
           r81 : out STD_LOGIC_VECTOR (15 downto 0);
           r82 : out STD_LOGIC_VECTOR (15 downto 0);
           r83 : out STD_LOGIC_VECTOR (15 downto 0);
           r84 : out STD_LOGIC_VECTOR (15 downto 0);
           r85 : out STD_LOGIC_VECTOR (15 downto 0);
           r86 : out STD_LOGIC_VECTOR (15 downto 0);
           r87 : out STD_LOGIC_VECTOR (15 downto 0);
           r88 : out STD_LOGIC_VECTOR (15 downto 0);
           r89 : out STD_LOGIC_VECTOR (15 downto 0);
           r90 : out STD_LOGIC_VECTOR (15 downto 0);
           r91 : out STD_LOGIC_VECTOR (15 downto 0);
           r92 : out STD_LOGIC_VECTOR (15 downto 0);
           r93 : out STD_LOGIC_VECTOR (15 downto 0);
           r94 : out STD_LOGIC_VECTOR (15 downto 0);
           r95 : out STD_LOGIC_VECTOR (15 downto 0);
           r96 : out STD_LOGIC_VECTOR (15 downto 0);
           r97 : out STD_LOGIC_VECTOR (15 downto 0);
           r98 : out STD_LOGIC_VECTOR (15 downto 0);
           r99 : out STD_LOGIC_VECTOR (15 downto 0)
           );
end register_bank;

architecture Behavioral of register_bank is

--type reg_array is array (0 to 99) of STD_LOGIC_VECTOR(15 downto 0);
--signal registros : reg_array;




begin

--process(clk)
--begin
--    if rising_edge(clk) then
--        if (addr < "1100100") then  -- "1100100" represents 100 in decimal
--            registros(to_integer(unsigned(addr))) <= d;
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
            r10 <= (others => '0');
            r11 <= (others => '0');
            r12 <= (others => '0');
            r13 <= (others => '0');
            r14 <= (others => '0');
            r15 <= (others => '0');
            r16 <= (others => '0');
            r17 <= (others => '0');
            r18 <= (others => '0');
            r19 <= (others => '0');
            r20 <= (others => '0');
            r21 <= (others => '0');
            r22 <= (others => '0');
            r23 <= (others => '0');
            r24 <= (others => '0');
            r25 <= (others => '0');
            r26 <= (others => '0');
            r27 <= (others => '0');
            r28 <= (others => '0');
            r29 <= (others => '0');
            r30 <= (others => '0');
            r31 <= (others => '0');
            r32 <= (others => '0');
            r33 <= (others => '0');
            r34 <= (others => '0');
            r35 <= (others => '0');
            r36 <= (others => '0');
            r37 <= (others => '0');
            r38 <= (others => '0');
            r39 <= (others => '0');
            r40 <= (others => '0');
            r41 <= (others => '0');
            r42 <= (others => '0');
            r43 <= (others => '0');
            r44 <= (others => '0');
            r45 <= (others => '0');
            r46 <= (others => '0');
            r47 <= (others => '0');
            r48 <= (others => '0');
            r49 <= (others => '0');
            r50 <= (others => '0');
            r51 <= (others => '0');
            r52 <= (others => '0');
            r53 <= (others => '0');
            r54 <= (others => '0');
            r55 <= (others => '0');
            r56 <= (others => '0');
            r57 <= (others => '0');
            r58 <= (others => '0');
            r59 <= (others => '0');
            r60 <= (others => '0');
            r61 <= (others => '0');
            r62 <= (others => '0');
            r63 <= (others => '0');
            r64 <= (others => '0');
            r65 <= (others => '0');
            r66 <= (others => '0');
            r67 <= (others => '0');
            r68 <= (others => '0');
            r69 <= (others => '0');
            r70 <= (others => '0');
            r71 <= (others => '0');
            r72 <= (others => '0');
            r73 <= (others => '0');
            r74 <= (others => '0');
            r75 <= (others => '0');
            r76 <= (others => '0');
            r77 <= (others => '0');
            r78 <= (others => '0');
            r79 <= (others => '0');
            r80 <= (others => '0');
            r81 <= (others => '0');
            r82 <= (others => '0');
            r83 <= (others => '0');
            r84 <= (others => '0');
            r85 <= (others => '0');
            r86 <= (others => '0');
            r87 <= (others => '0');
            r88 <= (others => '0');
            r89 <= (others => '0');
            r90 <= (others => '0');
            r91 <= (others => '0');
            r92 <= (others => '0');
            r93 <= (others => '0');
            r94 <= (others => '0');
            r95 <= (others => '0');
            r96 <= (others => '0');
            r97 <= (others => '0');
            r98 <= (others => '0');
            r99 <= (others => '0');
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
                    when "0001010"  => r10 <= d;
                    when "0001011"  => r11 <= d;
                    when "0001100"  => r12 <= d;
                    when "0001101"  => r13 <= d;
                    when "0001110"  => r14 <= d;
                    when "0001111"  => r15 <= d;
                    when "0010000"  => r16 <= d;
                    when "0010001"  => r17 <= d;
                    when "0010010"  => r18 <= d;
                    when "0010011"  => r19 <= d;
                    when "0010100"  => r20 <= d;
                    when "0010101"  => r21 <= d;
                    when "0010110"  => r22 <= d;
                    when "0010111"  => r23 <= d;
                    when "0011000"  => r24 <= d;
                    when "0011001"  => r25 <= d;
                    when "0011010"  => r26 <= d;
                    when "0011011"  => r27 <= d;
                    when "0011100"  => r28 <= d;
                    when "0011101"  => r29 <= d;
                    when "0011110"  => r30 <= d;
                    when "0011111"  => r31 <= d;
                    when "0100000"  => r32 <= d;
                    when "0100001"  => r33 <= d;
                    when "0100010"  => r34 <= d;
                    when "0100011"  => r35 <= d;
                    when "0100100"  => r36 <= d;
                    when "0100101"  => r37 <= d;
                    when "0100110"  => r38 <= d;
                    when "0100111"  => r39 <= d;
                    when "0101000"  => r40 <= d;
                    when "0101001"  => r41 <= d;
                    when "0101010"  => r42 <= d;
                    when "0101011"  => r43 <= d;
                    when "0101100"  => r44 <= d;
                    when "0101101"  => r45 <= d;
                    when "0101110"  => r46 <= d;
                    when "0101111"  => r47 <= d;
                    when "0110000"  => r48 <= d;
                    when "0110001"  => r49 <= d;
                    when "0110010"  => r50 <= d;
                    when "0110011"  => r51 <= d;
                    when "0110100"  => r52 <= d;
                    when "0110101"  => r53 <= d;
                    when "0110110"  => r54 <= d;
                    when "0110111"  => r55 <= d;
                    when "0111000"  => r56 <= d;
                    when "0111001"  => r57 <= d;
                    when "0111010"  => r58 <= d;
                    when "0111011"  => r59 <= d;
                    when "0111100"  => r60 <= d;
                    when "0111101"  => r61 <= d;
                    when "0111110"  => r62 <= d;
                    when "0111111"  => r63 <= d;
                    when "1000000"  => r64 <= d;
                    when "1000001"  => r65 <= d;
                    when "1000010"  => r66 <= d;
                    when "1000011"  => r67 <= d;
                    when "1000100"  => r68 <= d;
                    when "1000101"  => r69 <= d;
                    when "1000110"  => r70 <= d;
                    when "1000111"  => r71 <= d;
                    when "1001000"  => r72 <= d;
                    when "1001001"  => r73 <= d;
                    when "1001010"  => r74 <= d;
                    when "1001011"  => r75 <= d;
                    when "1001100"  => r76 <= d;
                    when "1001101"  => r77 <= d;
                    when "1001110"  => r78 <= d;
                    when "1001111"  => r79 <= d;
                    when "1010000"  => r80 <= d;
                    when "1010001"  => r81 <= d;
                    when "1010010"  => r82 <= d;
                    when "1010011"  => r83 <= d;
                    when "1010100"  => r84 <= d;
                    when "1010101"  => r85 <= d;
                    when "1010110"  => r86 <= d;
                    when "1010111"  => r87 <= d;
                    when "1011000"  => r88 <= d;
                    when "1011001"  => r89 <= d;
                    when "1011010"  => r90 <= d;
                    when "1011011"  => r91 <= d;
                    when "1011100"  => r92 <= d;
                    when "1011101"  => r93 <= d;
                    when "1011110"  => r94 <= d;
                    when "1011111"  => r95 <= d;
                    when "1100000"  => r96 <= d;
                    when "1100001"  => r97 <= d;
                    when "1100010"  => r98 <= d;
                    when "1100011"  => r99 <= d;
                    when others     => null; 
                end case;
             end if;   
        end if;
    end process;

end Behavioral;
