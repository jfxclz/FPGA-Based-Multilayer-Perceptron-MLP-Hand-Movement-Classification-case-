----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01.02.2025 21:39:10
-- Design Name: 
-- Module Name: network_control_fsm - Behavioral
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

entity network_control_fsm is
    Port ( rst : in STD_LOGIC;
           clk : in STD_LOGIC;
           start : in STD_LOGIC;
           n_10 : in STD_LOGIC;
           n_100 : in STD_LOGIC;
           inc : out STD_LOGIC;
           clr : out STD_LOGIC;
           ld_reg : out STD_LOGIC;
           input_select : out STD_LOGIC;
           weight_select : out STD_LOGIC_VECTOR (1 downto 0);
           layer_ok : out STD_LOGIC;
           ok : out STD_LOGIC;
           s_f_end : out STD_LOGIC);
end network_control_fsm;

architecture Behavioral of network_control_fsm is
type states is (IDLE, LAYER1_0, LAYER1_1, LAYER1_2, LAYER1_INC, LAYER1_3, LAYER1_4, LAYER1_RG, CLEAR_COUNT1, LAYER2_0, LAYER2_1, LAYER2_2, LAYER2_INC, LAYER2_3, LAYER2_4, LAYER2_RG, CLEAR_COUNT2, LAYER3_0, LAYER3_1, LAYER3_2, LAYER3_INC, LAYER3_3, LAYER3_4, LAYER3_RG, CLEAR_COUNT3, FINISH);
    signal current_state: states;
begin  
    state_transition: process(clk, rst)
    begin
        if rst = '1' then
            current_state <= IDLE;
        elsif rising_edge(clk) then
            case current_state is
                when IDLE => 
                    if start ='1' then 
                        current_state <= LAYER1_0;
                    end if;
                when LAYER1_0 => current_state <= LAYER1_1;
                when LAYER1_1 => current_state <= LAYER1_2;
                when LAYER1_2 => 
                    if n_100 = '1' then 
                        current_state <= LAYER1_RG;
                    else 
                        current_state <= LAYER1_INC;
                    end if;
                when LAYER1_INC => current_state <= LAYER1_3;
                when LAYER1_3 => current_state <= LAYER1_4;
                when LAYER1_4 => current_state <= LAYER1_2;
                when LAYER1_RG=> current_state <= CLEAR_COUNT1;
                when CLEAR_COUNT1=> current_state <= LAYER2_0;
                when LAYER2_0=> current_state <= LAYER2_1;
                when LAYER2_1=> current_state <= LAYER2_2;
                when LAYER2_2 => 
                    if n_100 = '1' then 
                        current_state <= LAYER2_RG;
                    else 
                        current_state <= LAYER2_INC;
                    end if;
                when LAYER2_INC => current_state <= LAYER2_3;
                when LAYER2_3 => current_state <= LAYER2_4;
                when LAYER2_4 => current_state <= LAYER2_2;
                when LAYER2_RG=> current_state <= CLEAR_COUNT2;
                when CLEAR_COUNT2=> current_state <= LAYER3_0;
                when LAYER3_0=> current_state <= LAYER3_1;
                when LAYER3_1=> current_state <= LAYER3_2;
                when LAYER3_2 => 
                    if n_10 = '1' then 
                        current_state <= LAYER3_RG;
                    else 
                        current_state <= LAYER3_INC;
                    end if;
                when LAYER3_INC => current_state <= LAYER3_3;
                when LAYER3_3 => current_state <= LAYER3_4;
                when LAYER3_4 => current_state <= LAYER3_2;
                when LAYER3_RG=> current_state <= CLEAR_COUNT3;
                when CLEAR_COUNT3=> current_state <= FINISH;
                when FINISH => 
                    if start ='1' then 
                        current_state <= IDLE;
                    end if;
                when others => current_state <= IDLE;
            end case;
        end if;
    end process;

    output_logic: process(current_state)
    begin
        case current_state is
            when LAYER1_1 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='0'; weight_select<="00"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER1_2 =>   inc<='0'; clr<='0'; ld_reg<='1'; input_select<='0'; weight_select<="00"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER1_4 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='0'; weight_select<="00"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER1_INC => inc<='1'; clr<='0'; ld_reg<='0'; input_select<='0'; weight_select<="00"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER1_RG =>  inc<='0'; clr<='0'; ld_reg<='0'; input_select<='0'; weight_select<="00"; layer_ok<='1'; ok<='0'; s_f_end<='0';
            when CLEAR_COUNT1 =>  inc<='0'; clr<='1'; ld_reg<='0'; input_select<='0'; weight_select<="00"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER2_0 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="01"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER2_1 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="01"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER2_2 =>   inc<='0'; clr<='0'; ld_reg<='1'; input_select<='1'; weight_select<="01"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER2_INC => inc<='1'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="01"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER2_3 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="01"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER2_4 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="01"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER2_RG =>  inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="01"; layer_ok<='1'; ok<='0'; s_f_end<='0';
            when CLEAR_COUNT2 =>  inc<='0'; clr<='1'; ld_reg<='0'; input_select<='1'; weight_select<="01"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER3_0 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="10"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER3_1 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="10"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER3_2 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="10"; layer_ok<='0'; ok<='1'; s_f_end<='0';
            when LAYER3_INC => inc<='1'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="10"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER3_3 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="10"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER3_4 =>   inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="10"; layer_ok<='0'; ok<='0'; s_f_end<='0';
            when LAYER3_RG =>  inc<='0'; clr<='0'; ld_reg<='0'; input_select<='1'; weight_select<="10"; layer_ok<='0'; ok<='0'; s_f_end<='1';
            when CLEAR_COUNT3 =>  inc<='0'; clr<='1'; ld_reg<='0'; input_select<='0'; weight_select<="10"; layer_ok<='0'; ok<='0'; s_f_end<='1';
            when FINISH =>       inc<='0'; clr<='0'; ld_reg<='0'; input_select<='0'; weight_select<="00"; layer_ok<='0'; ok<='0'; s_f_end<='1';
            when others =>    inc<='0'; clr<='0'; ld_reg<='0'; input_select<='0'; weight_select<="00"; layer_ok<='0'; ok<='0'; s_f_end<='0';
        end case;
    end process;

    end Behavioral;
