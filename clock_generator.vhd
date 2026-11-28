----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 14.02.2025 14:17:00
-- Design Name:
-- Module Name: clock_generator - Behavioral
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

entity clock_generator is
    generic( n: integer:= 4;
             lim: integer:= 10);
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           clk_out : out STD_LOGIC);
end clock_generator;

architecture Behavioral of clock_generator is

component clock_fsm is
Port ( a : in STD_LOGIC;
       clk : in STD_LOGIC;
       rst : in STD_LOGIC;
       clk_out : out STD_LOGIC);
end component;

component enable_prescaler is
      generic(n: integer:= 17;
              lim: integer:= 99999);
 Port ( h : out STD_LOGIC;
        clk : in STD_LOGIC;
        en : in STD_LOGIC;
        rst : in STD_LOGIC);
end component;

    signal clock_enable: STD_LOGIC;
begin

    U0: enable_prescaler generic map(n=>n, lim=>lim) Port map(
    h => clock_enable,
    clk => clk,
    en => '1',
    rst => rst);

    U1: clock_fsm Port map(
    a => clock_enable,
    clk => clk,
    rst => rst,
    clk_out => clk_out);
end Behavioral;
