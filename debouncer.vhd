
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity debouncer is
    generic (
        n   : integer := 17;
        lim : integer := 9999
    );
    Port (
        clk          : in  STD_LOGIC;
        rst          : in  STD_LOGIC;
        button       : in  STD_LOGIC;
        debounced_button : out STD_LOGIC
    );
end debouncer;

architecture Behavioral of debouncer is

    component button_fsm is
        Port (
            a       : in  STD_LOGIC;
            h       : in  STD_LOGIC;
            clk     : in  STD_LOGIC;
            rst     : in  STD_LOGIC;
            a_adj   : out STD_LOGIC;
            pre_en  : out STD_LOGIC
        );
    end component;

    component enable_prescaler is
        generic (
            n   : integer := 17;
            lim : integer := 99999
        );
        Port (
            h   : out STD_LOGIC;
            clk : in  STD_LOGIC;
            en  : in  STD_LOGIC;
            rst : in  STD_LOGIC
        );
    end component;

    signal pre_en : STD_LOGIC;
    signal h      : STD_LOGIC;

begin

    BUTTON_FSM_INST : button_fsm
        Port map (
            a      => button,
            h      => h,
            clk    => clk,
            rst    => rst,
            a_adj  => debounced_button,
            pre_en => pre_en
        );

    PRESCALER_INST : enable_prescaler
        generic map (n, lim)
        Port map (
            h   => h,
            clk => clk,
            en  => pre_en,
            rst => rst
        );

end Behavioral;
