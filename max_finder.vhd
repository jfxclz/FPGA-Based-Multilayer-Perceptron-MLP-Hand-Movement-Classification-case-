----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 31.01.2025 14:34:46
-- Design Name:
-- Module Name: max_finder - Behavioral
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

entity max_finder is
    Port ( start: in STD_LOGIC;
           x0 : in STD_LOGIC_VECTOR (15 downto 0);
           x1 : in STD_LOGIC_VECTOR (15 downto 0);
           x2 : in STD_LOGIC_VECTOR (15 downto 0);
           x3 : in STD_LOGIC_VECTOR (15 downto 0);
           x4 : in STD_LOGIC_VECTOR (15 downto 0);
           x5 : in STD_LOGIC_VECTOR (15 downto 0);
           x6 : in STD_LOGIC_VECTOR (15 downto 0);
           x7 : in STD_LOGIC_VECTOR (15 downto 0);
           x8 : in STD_LOGIC_VECTOR (15 downto 0);
           x9 : in STD_LOGIC_VECTOR (15 downto 0);
           y : out STD_LOGIC_VECTOR (9 downto 0));
end max_finder;

architecture Behavioral of max_finder is

component max_comparator is
    Port ( a : in STD_LOGIC_VECTOR (15 downto 0);
           b : in STD_LOGIC_VECTOR (15 downto 0);
           c : out STD_LOGIC_VECTOR (15 downto 0));
end component;

signal c1: STD_LOGIC_VECTOR (15 downto 0 );
signal c2: STD_LOGIC_VECTOR (15 downto 0 );
signal c3: STD_LOGIC_VECTOR (15 downto 0 );
signal c4: STD_LOGIC_VECTOR (15 downto 0 );
signal c5: STD_LOGIC_VECTOR (15 downto 0 );
signal c6: STD_LOGIC_VECTOR (15 downto 0 );
signal c7: STD_LOGIC_VECTOR (15 downto 0 );
signal c8: STD_LOGIC_VECTOR (15 downto 0 );
signal c9: STD_LOGIC_VECTOR (15 downto 0 );


begin

    U1:max_comparator port map(
    a => x0,
    b => x1,
    c => c1);

    U2:max_comparator port map(
    a => c1,
    b => x2,
    c => c2);

    U3:max_comparator port map(
    a => c2,
    b => x3,
    c => c3);

    U4:max_comparator port map(
    a => c3,
    b => x4,
    c => c4);

    U5:max_comparator port map(
    a => c4,
    b => x5,
    c => c5);

    U6:max_comparator port map(
    a => c5,
    b => x6,
    c => c6);

    U7:max_comparator port map(
    a => c6,
    b => x7,
    c => c7);

    U8:max_comparator port map(
    a => c7,
    b => x8,
    c => c8);

    U9:max_comparator port map(
    a => c8,
    b => x9,
    c => c9);

    output_logic: process(start, x1,x0,x2,x3,x4,x5,x6,x7,x8,x9,c1,c2,c3,c4,c5,c6,c7,c8,c9)
        begin
        if start = '0' then
            y<="0000000000";
        else
            if c9 = x0 then
                y(0)<='1';
            else
                y(0)<='0';
            end if;

            if c9 = x1 then
                y(1)<='1';
            else
                y(1)<='0';
            end if;

            if c9 = x2 then
                y(2)<='1';
            else
                y(2)<='0';
            end if;

            if c9 = x3 then
                y(3)<='1';
            else
                y(3)<='0';
            end if;

            if c9 = x4 then
                y(4)<='1';
            else
                y(4)<='0';
            end if;


            if c9 = x5 then
                y(5)<='1';
            else
                y(5)<='0';
            end if;


            if c9 = x6 then
                y(6)<='1';
            else
                y(6)<='0';
            end if;

            if c9 = x7 then
                y(7)<='1';
            else
                y(7)<='0';
            end if;

            if c9 = x8 then
                y(8)<='1';
            else
                y(8)<='0';
            end if;

            if c9 = x9 then
                y(9)<='1';
            else
                y(9)<='0';
            end if;
        end if;



--            case unsigned(c9) is
--                when unsigned(x0) => y <= "1000000000";
--                when unsigned(x1) => y <= "0100000000";
--                when unsigned(x2) => y <= "0010000000";
--                when unsigned(x3) => y <= "0001000000";
--                when unsigned(x4) => y <= "0000100000";
--                when unsigned(x5) => y <= "0000010000";
--                when unsigned(x6) => y <= "0000001000";
--                when unsigned(x7) => y <= "0000000100";
--                when unsigned(x8) => y <= "0000000010";
--                when unsigned(x9) => y <= "0000000001";
--                when others => y <= "0000000000";
--            end case;
    end process;

end Behavioral;
