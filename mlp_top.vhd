----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.01.2025 22:22:43
-- Design Name: 
-- Module Name: mlp - Behavioral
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

entity mlp is
    generic (n: integer:=1071;
             n2: integer:=1599 );
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           start : in STD_LOGIC;
           x : in STD_LOGIC_VECTOR (6 downto 0);
           f_end : out STD_LOGIC;
           y : out STD_LOGIC_VECTOR (9 downto 0));
end mlp;

architecture Behavioral of mlp is
    
    component clock_generator is 
    generic( n: integer:= 4;
           lim: integer:= 10);
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           clk_out : out STD_LOGIC);
    end component;    
    
    component register_n_bits is
    generic( n: integer:=7);
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           d : in STD_LOGIC_VECTOR (n-1 downto 0);
           q : out STD_LOGIC_VECTOR (n-1 downto 0));
    end component;
    
    component debouncer is generic(n: integer:= 17;
        lim: integer:= 9999);
    Port ( clk : in STD_LOGIC;
        rst : in STD_LOGIC;
        button : in STD_LOGIC;
        debounced_button : out STD_LOGIC);
    end component;


    component input_rom IS
      PORT (
        clka : IN STD_LOGIC;
        rsta : IN STD_LOGIC;
        addra : IN STD_LOGIC_VECTOR(6 DOWNTO 0);
        douta : OUT STD_LOGIC_VECTOR(1071 DOWNTO 0);
        rsta_busy : OUT STD_LOGIC
      );
    END component;
       
    component weight_rom IS
      PORT (
        clka : IN STD_LOGIC;
        rsta : IN STD_LOGIC;
        addra : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        douta : OUT STD_LOGIC_VECTOR(1599 DOWNTO 0);
        rsta_busy : OUT STD_LOGIC
      );
    END component;
    
    component weight_memory_selector is
    Port ( selection : in STD_LOGIC_VECTOR (1 downto 0);
           count_in : in STD_LOGIC_VECTOR (6 downto 0);
           count_out : out STD_LOGIC_VECTOR (7 downto 0));
    end component;  
    
    component network_control_fsm is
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
    end component;
    
    component flag_counter is
     Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           inc : in STD_LOGIC;
           clr : in STD_LOGIC;
           n_10 : out STD_LOGIC;
           n_100 : out STD_LOGIC;
           count : out STD_LOGIC_VECTOR (6 downto 0));
    end component;


    component bias_rom IS
      PORT (
        clka : IN STD_LOGIC;
        rsta : IN STD_LOGIC;
        addra : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        douta : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        rsta_busy : OUT STD_LOGIC
      );
    END component;
    
    component mux_2_to_1 is
    Port ( a : in STD_LOGIC_VECTOR (15 downto 0);
           b : in STD_LOGIC_VECTOR (15 downto 0);
           sel : in STD_LOGIC;
           s : out STD_LOGIC_VECTOR (15 downto 0));
    end component;
        
    
    component mul is
    generic ( n : integer := 16;
              m : integer := 16);
              
    Port ( a : in STD_LOGIC_VECTOR (n-1 downto 0);
           b : in STD_LOGIC_VECTOR (m-1 downto 0);
           p : out STD_LOGIC_VECTOR (m+n-1 downto 0));
    end component;
    
    
    component adder_100_inputs_n_bits is
    generic ( n: integer:=32 );
    port(
    input_1 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_2 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_3 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_4 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_5 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_6 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_7 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_8 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_9 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_10 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_11 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_12 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_13 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_14 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_15 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_16 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_17 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_18 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_19 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_20 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_21 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_22 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_23 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_24 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_25 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_26 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_27 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_28 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_29 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_30 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_31 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_32 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_33 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_34 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_35 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_36 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_37 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_38 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_39 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_40 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_41 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_42 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_43 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_44 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_45 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_46 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_47 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_48 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_49 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_50 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_51 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_52 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_53 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_54 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_55 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_56 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_57 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_58 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_59 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_60 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_61 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_62 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_63 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_64 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_65 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_66 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_67 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_68 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_69 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_70 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_71 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_72 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_73 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_74 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_75 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_76 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_77 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_78 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_79 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_80 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_81 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_82 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_83 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_84 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_85 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_86 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_87 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_88 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_89 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_90 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_91 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_92 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_93 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_94 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_95 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_96 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_97 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_98 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_99 : in STD_LOGIC_VECTOR (n-1 downto 0);
    input_100 : in STD_LOGIC_VECTOR (n-1 downto 0);
    bias : in STD_LOGIC_VECTOR (n-1 downto 0);
    sum : out STD_LOGIC_VECTOR (n-1 downto 0));
    end component;
    
    component demux_1_to_2 is
    generic(n: integer:=32;
            m: integer:= 1);
        
    Port ( e : in STD_LOGIC_VECTOR (n-1 downto 0);
           sel : in STD_LOGIC;
           s1 : out STD_LOGIC_VECTOR (n-1 downto 0);
           s2 : out STD_LOGIC_VECTOR (n-1 downto 0));
    end component;

    
    component relu is
    Port ( x : in STD_LOGIC_VECTOR (31 downto 0);
           y : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    
    component register_bank is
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
    end component;
    
    component previous_register_bank is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           ld : in STD_LOGIC;
           d0 : in STD_LOGIC_VECTOR (15 downto 0);
           d1 : in STD_LOGIC_VECTOR (15 downto 0);
           d2 : in STD_LOGIC_VECTOR (15 downto 0);
           d3 : in STD_LOGIC_VECTOR (15 downto 0);
           d4 : in STD_LOGIC_VECTOR (15 downto 0);
           d5 : in STD_LOGIC_VECTOR (15 downto 0);
           d6 : in STD_LOGIC_VECTOR (15 downto 0);
           d7 : in STD_LOGIC_VECTOR (15 downto 0);
           d8 : in STD_LOGIC_VECTOR (15 downto 0);
           d9 : in STD_LOGIC_VECTOR (15 downto 0);
           d10 : in STD_LOGIC_VECTOR (15 downto 0);
           d11 : in STD_LOGIC_VECTOR (15 downto 0);
           d12 : in STD_LOGIC_VECTOR (15 downto 0);
           d13 : in STD_LOGIC_VECTOR (15 downto 0);
           d14 : in STD_LOGIC_VECTOR (15 downto 0);
           d15 : in STD_LOGIC_VECTOR (15 downto 0);
           d16 : in STD_LOGIC_VECTOR (15 downto 0);
           d17 : in STD_LOGIC_VECTOR (15 downto 0);
           d18 : in STD_LOGIC_VECTOR (15 downto 0);
           d19 : in STD_LOGIC_VECTOR (15 downto 0);
           d20 : in STD_LOGIC_VECTOR (15 downto 0);
           d21 : in STD_LOGIC_VECTOR (15 downto 0);
           d22 : in STD_LOGIC_VECTOR (15 downto 0);
           d23 : in STD_LOGIC_VECTOR (15 downto 0);
           d24 : in STD_LOGIC_VECTOR (15 downto 0);
           d25 : in STD_LOGIC_VECTOR (15 downto 0);
           d26 : in STD_LOGIC_VECTOR (15 downto 0);
           d27 : in STD_LOGIC_VECTOR (15 downto 0);
           d28 : in STD_LOGIC_VECTOR (15 downto 0);
           d29 : in STD_LOGIC_VECTOR (15 downto 0);
           d30 : in STD_LOGIC_VECTOR (15 downto 0);
           d31 : in STD_LOGIC_VECTOR (15 downto 0);
           d32 : in STD_LOGIC_VECTOR (15 downto 0);
           d33 : in STD_LOGIC_VECTOR (15 downto 0);
           d34 : in STD_LOGIC_VECTOR (15 downto 0);
           d35 : in STD_LOGIC_VECTOR (15 downto 0);
           d36 : in STD_LOGIC_VECTOR (15 downto 0);
           d37 : in STD_LOGIC_VECTOR (15 downto 0);
           d38 : in STD_LOGIC_VECTOR (15 downto 0);
           d39 : in STD_LOGIC_VECTOR (15 downto 0);
           d40 : in STD_LOGIC_VECTOR (15 downto 0);
           d41 : in STD_LOGIC_VECTOR (15 downto 0);
           d42 : in STD_LOGIC_VECTOR (15 downto 0);
           d43 : in STD_LOGIC_VECTOR (15 downto 0);
           d44 : in STD_LOGIC_VECTOR (15 downto 0);
           d45 : in STD_LOGIC_VECTOR (15 downto 0);
           d46 : in STD_LOGIC_VECTOR (15 downto 0);
           d47 : in STD_LOGIC_VECTOR (15 downto 0);
           d48 : in STD_LOGIC_VECTOR (15 downto 0);
           d49 : in STD_LOGIC_VECTOR (15 downto 0);
           d50 : in STD_LOGIC_VECTOR (15 downto 0);
           d51 : in STD_LOGIC_VECTOR (15 downto 0);
           d52 : in STD_LOGIC_VECTOR (15 downto 0);
           d53 : in STD_LOGIC_VECTOR (15 downto 0);
           d54 : in STD_LOGIC_VECTOR (15 downto 0);
           d55 : in STD_LOGIC_VECTOR (15 downto 0);
           d56 : in STD_LOGIC_VECTOR (15 downto 0);
           d57 : in STD_LOGIC_VECTOR (15 downto 0);
           d58 : in STD_LOGIC_VECTOR (15 downto 0);
           d59 : in STD_LOGIC_VECTOR (15 downto 0);
           d60 : in STD_LOGIC_VECTOR (15 downto 0);
           d61 : in STD_LOGIC_VECTOR (15 downto 0);
           d62 : in STD_LOGIC_VECTOR (15 downto 0);
           d63 : in STD_LOGIC_VECTOR (15 downto 0);
           d64 : in STD_LOGIC_VECTOR (15 downto 0);
           d65 : in STD_LOGIC_VECTOR (15 downto 0);
           d66 : in STD_LOGIC_VECTOR (15 downto 0);
           d67 : in STD_LOGIC_VECTOR (15 downto 0);
           d68 : in STD_LOGIC_VECTOR (15 downto 0);
           d69 : in STD_LOGIC_VECTOR (15 downto 0);
           d70 : in STD_LOGIC_VECTOR (15 downto 0);
           d71 : in STD_LOGIC_VECTOR (15 downto 0);
           d72 : in STD_LOGIC_VECTOR (15 downto 0);
           d73 : in STD_LOGIC_VECTOR (15 downto 0);
           d74 : in STD_LOGIC_VECTOR (15 downto 0);
           d75 : in STD_LOGIC_VECTOR (15 downto 0);
           d76 : in STD_LOGIC_VECTOR (15 downto 0);
           d77 : in STD_LOGIC_VECTOR (15 downto 0);
           d78 : in STD_LOGIC_VECTOR (15 downto 0);
           d79 : in STD_LOGIC_VECTOR (15 downto 0);
           d80 : in STD_LOGIC_VECTOR (15 downto 0);
           d81 : in STD_LOGIC_VECTOR (15 downto 0);
           d82 : in STD_LOGIC_VECTOR (15 downto 0);
           d83 : in STD_LOGIC_VECTOR (15 downto 0);
           d84 : in STD_LOGIC_VECTOR (15 downto 0);
           d85 : in STD_LOGIC_VECTOR (15 downto 0);
           d86 : in STD_LOGIC_VECTOR (15 downto 0);
           d87 : in STD_LOGIC_VECTOR (15 downto 0);
           d88 : in STD_LOGIC_VECTOR (15 downto 0);
           d89 : in STD_LOGIC_VECTOR (15 downto 0);
           d90 : in STD_LOGIC_VECTOR (15 downto 0);
           d91 : in STD_LOGIC_VECTOR (15 downto 0);
           d92 : in STD_LOGIC_VECTOR (15 downto 0);
           d93 : in STD_LOGIC_VECTOR (15 downto 0);
           d94 : in STD_LOGIC_VECTOR (15 downto 0);
           d95 : in STD_LOGIC_VECTOR (15 downto 0);
           d96 : in STD_LOGIC_VECTOR (15 downto 0);
           d97 : in STD_LOGIC_VECTOR (15 downto 0);
           d98 : in STD_LOGIC_VECTOR (15 downto 0);
           d99 : in STD_LOGIC_VECTOR (15 downto 0);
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
    end component;

    component output_register_bank is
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
    end component;
    
    component max_finder is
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
    end component;

----------------------------------------------------------------------------------------------------------------------------------------------
    signal clk_int :STD_LOGIC;
    signal rst_neg : STD_LOGIC;
----------------------- rom entradas
    signal w_x  : STD_LOGIC_VECTOR (1071 downto 0);
--    signal entrada : STD_LOGIC_VECTOR (14 downto 0);
    
 --------------------------------------- control
    signal w_n_10 : STD_LOGIC;
    signal w_n_100:  STD_LOGIC;
    signal w_inc :STD_LOGIC;
    signal w_clr : STD_LOGIC;
    signal w_ld_reg : STD_LOGIC;
    signal w_input_select : STD_LOGIC;
    signal w_weight_select : STD_LOGIC_VECTOR (1 downto 0);
    signal w_layer_ok : STD_LOGIC;
    signal w_ok : STD_LOGIC;
    signal w_f_end : STD_LOGIC;
     
-------------------------contador
    signal w_cta : STD_LOGIC_VECTOR (6 downto 0);
    signal w_cta_pesos : STD_LOGIC_VECTOR (7 downto 0);
   
   
 ----------------------- rom pesos 
    signal w_p : STD_LOGIC_VECTOR (1599 downto 0);
    -------------------------------------- sesgos
    signal w_ses : STD_LOGIC_VECTOR (31 downto 0);
    signal w_rses : STD_LOGIC_VECTOR (31 downto 0);
    
    --------------------------------------- mux 2 a 1
    signal w_rp1 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp2 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp3 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp4 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp5 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp6 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp7 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp8 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp9 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp10 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp11 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp12 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp13 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp14 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp15 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp16 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp17 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp18 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp19 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp20 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp21 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp22 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp23 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp24 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp25 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp26 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp27 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp28 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp29 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp30 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp31 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp32 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp33 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp34 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp35 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp36 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp37 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp38 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp39 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp40 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp41 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp42 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp43 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp44 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp45 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp46 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp47 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp48 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp49 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp50 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp51 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp52 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp53 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp54 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp55 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp56 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp57 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp58 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp59 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp60 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp61 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp62 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp63 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp64 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp65 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp66 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp67 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp68 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp69 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp70 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp71 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp72 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp73 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp74 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp75 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp76 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp77 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp78 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp79 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp80 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp81 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp82 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp83 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp84 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp85 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp86 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp87 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp88 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp89 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp90 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp91 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp92 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp93 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp94 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp95 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp96 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp97 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp98 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp99 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rp100 : STD_LOGIC_VECTOR (15 downto 0);
    
    signal w_me1 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me2 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me3 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me4 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me5 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me6 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me7 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me8 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me9 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me10 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me11 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me12 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me13 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me14 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me15 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me16 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me17 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me18 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me19 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me20 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me21 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me22 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me23 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me24 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me25 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me26 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me27 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me28 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me29 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me30 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me31 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me32 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me33 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me34 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me35 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me36 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me37 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me38 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me39 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me40 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me41 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me42 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me43 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me44 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me45 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me46 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me47 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me48 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me49 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me50 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me51 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me52 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me53 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me54 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me55 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me56 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me57 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me58 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me59 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me60 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me61 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me62 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me63 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me64 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me65 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me66 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me67 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me68 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me69 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me70 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me71 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me72 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me73 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me74 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me75 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me76 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me77 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me78 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me79 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me80 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me81 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me82 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me83 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me84 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me85 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me86 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me87 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me88 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me89 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me90 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me91 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me92 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me93 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me94 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me95 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me96 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me97 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me98 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me99 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_me100 : STD_LOGIC_VECTOR (15 downto 0);
    
    ---------------------------------------------------- mux 3 a 1
    signal w_mp1 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp2 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp3 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp4 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp5 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp6 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp7 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp8 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp9 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp10 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp11 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp12 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp13 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp14 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp15 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp16 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp17 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp18 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp19 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp20 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp21 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp22 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp23 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp24 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp25 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp26 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp27 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp28 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp29 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp30 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp31 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp32 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp33 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp34 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp35 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp36 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp37 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp38 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp39 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp40 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp41 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp42 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp43 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp44 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp45 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp46 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp47 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp48 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp49 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp50 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp51 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp52 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp53 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp54 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp55 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp56 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp57 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp58 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp59 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp60 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp61 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp62 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp63 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp64 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp65 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp66 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp67 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp68 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp69 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp70 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp71 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp72 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp73 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp74 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp75 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp76 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp77 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp78 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp79 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp80 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp81 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp82 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp83 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp84 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp85 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp86 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp87 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp88 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp89 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp90 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp91 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp92 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp93 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp94 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp95 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp96 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp97 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp98 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp99 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_mp100 : STD_LOGIC_VECTOR (15 downto 0);
    
    
    ------------------------ multiplicador
    signal w_ml1 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml2 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml3 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml4 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml5 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml6 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml7 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml8 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml9 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml10 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml11 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml12 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml13 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml14 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml15 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml16 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml17 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml18 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml19 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml20 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml21 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml22 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml23 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml24 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml25 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml26 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml27 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml28 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml29 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml30 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml31 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml32 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml33 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml34 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml35 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml36 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml37 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml38 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml39 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml40 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml41 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml42 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml43 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml44 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml45 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml46 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml47 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml48 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml49 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml50 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml51 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml52 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml53 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml54 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml55 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml56 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml57 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml58 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml59 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml60 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml61 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml62 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml63 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml64 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml65 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml66 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml67 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml68 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml69 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml70 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml71 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml72 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml73 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml74 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml75 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml76 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml77 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml78 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml79 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml80 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml81 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml82 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml83 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml84 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml85 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml86 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml87 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml88 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml89 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml90 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml91 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml92 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml93 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml94 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml95 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml96 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml97 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml98 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml99 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_ml100 : STD_LOGIC_VECTOR (31 downto 0);
    
    signal w_mlr1 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr2 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr3 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr4 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr5 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr6 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr7 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr8 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr9 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr10 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr11 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr12 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr13 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr14 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr15 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr16 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr17 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr18 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr19 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr20 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr21 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr22 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr23 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr24 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr25 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr26 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr27 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr28 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr29 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr30 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr31 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr32 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr33 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr34 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr35 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr36 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr37 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr38 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr39 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr40 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr41 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr42 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr43 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr44 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr45 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr46 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr47 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr48 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr49 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr50 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr51 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr52 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr53 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr54 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr55 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr56 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr57 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr58 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr59 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr60 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr61 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr62 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr63 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr64 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr65 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr66 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr67 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr68 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr69 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr70 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr71 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr72 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr73 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr74 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr75 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr76 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr77 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr78 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr79 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr80 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr81 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr82 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr83 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr84 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr85 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr86 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr87 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr88 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr89 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr90 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr91 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr92 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr93 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr94 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr95 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr96 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr97 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr98 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr99 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_mlr100 : STD_LOGIC_VECTOR (31 downto 0);
    ------------- sumador
    signal w_sum : STD_LOGIC_VECTOR (31 downto 0);
    
    ----------------------------------------demux 
    signal w_demuxs1 : STD_LOGIC_VECTOR (31 downto 0);
    signal w_demuxs2 : STD_LOGIC_VECTOR (31 downto 0);
    
    -------------------------------------- relu
    signal w_relu : STD_LOGIC_VECTOR (31 downto 0);
    
    --------- registros
    signal w_ra1 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra2 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra3 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra4 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra5 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra6 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra7 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra8 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra9 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra10 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra11 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra12 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra13 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra14 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra15 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra16 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra17 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra18 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra19 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra20 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra21 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra22 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra23 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra24 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra25 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra26 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra27 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra28 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra29 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra30 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra31 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra32 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra33 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra34 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra35 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra36 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra37 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra38 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra39 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra40 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra41 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra42 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra43 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra44 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra45 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra46 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra47 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra48 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra49 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra50 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra51 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra52 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra53 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra54 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra55 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra56 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra57 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra58 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra59 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra60 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra61 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra62 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra63 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra64 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra65 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra66 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra67 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra68 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra69 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra70 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra71 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra72 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra73 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra74 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra75 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra76 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra77 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra78 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra79 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra80 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra81 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra82 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra83 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra84 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra85 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra86 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra87 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra88 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra89 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra90 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra91 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra92 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra93 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra94 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra95 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra96 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra97 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra98 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra99 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_ra100 : STD_LOGIC_VECTOR (15 downto 0);
    
    
    --- resgistrpos salidas 
    signal w_rs1 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rs2 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rs3 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rs4 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rs5 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rs6 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rs7 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rs8 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rs9 : STD_LOGIC_VECTOR (15 downto 0);
    signal w_rs10 : STD_LOGIC_VECTOR (15 downto 0);
    
--    signal w_ctax : STD_LOGIC_VECTOR (3 downto 0);
    signal w_start : STD_LOGIC;
--    signal w_einc : STD_LOGIC;
--    signal w_edec : STD_LOGIC;
    signal w_rest_f_end : STD_LOGIC;
--    signal y_int : STD_LOGIC_VECTOR (9 downto 0);
--    signal x_int : STD_LOGIC_VECTOR (6 downto 0);
 ----------------------------------------------------------------------------------------------------------------------------
begin
    rst_neg <=rst;
    w_rest_f_end <= rst or w_f_end;

    CLK_GEN: clock_generator generic map(n=>16, lim=>1) Port map( 
    clk => clk,
    rst => rst,
    clk_out => clk_int);

    --clk_int<=clk;
    U0_3: debouncer generic map(n=>20, lim=>9999) 
    Port map( 
    clk => clk_int,
    rst => rst,
    button => start,
    debounced_button => w_start);
    
--   x_int <= "000"&x;
    U1: input_rom PORT map(
    clka => clk_int,
    rsta => rst_neg,
    addra => x,
    douta => w_x,
    rsta_busy  => open);
        
    
    U2: network_control_fsm Port map( 
    rst => rst,
    clk => clk_int,
    start => w_start,
    n_10 => w_n_10,
    n_100 => w_n_100,
    inc => w_inc,
    clr => w_clr,
    ld_reg => w_ld_reg,
    input_select => w_input_select,
    weight_select => w_weight_select,
    layer_ok => w_layer_ok,
    ok => w_ok,
    s_f_end => w_f_end);
    
    U3: flag_counter Port map( 
    clk => clk_int,
    rst => rst,
    inc => w_inc,
    clr => w_clr,
    n_10 => w_n_10,
    n_100 => w_n_100,
    count => w_cta);
    
 
    U4: weight_rom PORT map(
    clka => clk_int,
    rsta => rst_neg,
    addra => w_cta_pesos,
    douta => w_p,
    rsta_busy => open);
   
    
    U6: weight_memory_selector  Port map( 
    selection => w_weight_select,
    count_in => w_cta,
    count_out => w_cta_pesos);
    

    U7: bias_rom PORT map(
    clka => clk_int,
    rsta => rst_neg,
    addra => w_cta_pesos,
    douta => w_ses,
    rsta_busy => open);

    M2T1_1: mux_2_to_1 Port map( a => w_x(n downto n-16+1), b => w_rp1, sel => w_input_select, s => w_me1);
    M2T1_2: mux_2_to_1 Port map( a => w_x(n-16 downto n-(16*2)+1), b => w_rp2, sel => w_input_select, s => w_me2);
    M2T1_3: mux_2_to_1 Port map( a => w_x(n-(16*2) downto n-(16*3)+1), b => w_rp3, sel => w_input_select, s => w_me3);
    M2T1_4: mux_2_to_1 Port map( a => w_x(n-(16*3) downto n-(16*4)+1), b => w_rp4, sel => w_input_select, s => w_me4);
    M2T1_5: mux_2_to_1 Port map( a => w_x(n-(16*4) downto n-(16*5)+1), b => w_rp5, sel => w_input_select, s => w_me5);
    M2T1_6: mux_2_to_1 Port map( a => w_x(n-(16*5) downto n-(16*6)+1), b => w_rp6, sel => w_input_select, s => w_me6);
    M2T1_7: mux_2_to_1 Port map( a => w_x(n-(16*6) downto n-(16*7)+1), b => w_rp7, sel => w_input_select, s => w_me7);
    M2T1_8: mux_2_to_1 Port map( a => w_x(n-(16*7) downto n-(16*8)+1), b => w_rp8, sel => w_input_select, s => w_me8);
    M2T1_9: mux_2_to_1 Port map( a => w_x(n-(16*8) downto n-(16*9)+1), b => w_rp9, sel => w_input_select, s => w_me9);
    M2T1_10: mux_2_to_1 Port map( a => w_x(n-(16*9) downto n-(16*10)+1), b => w_rp10, sel => w_input_select, s => w_me10);
    M2T1_11: mux_2_to_1 Port map( a => w_x(n-(16*10) downto n-(16*11)+1), b => w_rp11, sel => w_input_select, s => w_me11);
    M2T1_12: mux_2_to_1 Port map( a => w_x(n-(16*11) downto n-(16*12)+1), b => w_rp12, sel => w_input_select, s => w_me12);
    M2T1_13: mux_2_to_1 Port map( a => w_x(n-(16*12) downto n-(16*13)+1), b => w_rp13, sel => w_input_select, s => w_me13);
    M2T1_14: mux_2_to_1 Port map( a => w_x(n-(16*13) downto n-(16*14)+1), b => w_rp14, sel => w_input_select, s => w_me14);
    M2T1_15: mux_2_to_1 Port map( a => w_x(n-(16*14) downto n-(16*15)+1), b => w_rp15, sel => w_input_select, s => w_me15);
    M2T1_16: mux_2_to_1 Port map( a => w_x(n-(16*15) downto n-(16*16)+1), b => w_rp16, sel => w_input_select, s => w_me16);
    M2T1_17: mux_2_to_1 Port map( a => w_x(n-(16*16) downto n-(16*17)+1), b => w_rp17, sel => w_input_select, s => w_me17);
    M2T1_18: mux_2_to_1 Port map( a => w_x(n-(16*17) downto n-(16*18)+1), b => w_rp18, sel => w_input_select, s => w_me18);
    M2T1_19: mux_2_to_1 Port map( a => w_x(n-(16*18) downto n-(16*19)+1), b => w_rp19, sel => w_input_select, s => w_me19);
    M2T1_20: mux_2_to_1 Port map( a => w_x(n-(16*19) downto n-(16*20)+1), b => w_rp20, sel => w_input_select, s => w_me20);
    M2T1_21: mux_2_to_1 Port map( a => w_x(n-(16*20) downto n-(16*21)+1), b => w_rp21, sel => w_input_select, s => w_me21);
    M2T1_22: mux_2_to_1 Port map( a => w_x(n-(16*21) downto n-(16*22)+1), b => w_rp22, sel => w_input_select, s => w_me22);
    M2T1_23: mux_2_to_1 Port map( a => w_x(n-(16*22) downto n-(16*23)+1), b => w_rp23, sel => w_input_select, s => w_me23);
    M2T1_24: mux_2_to_1 Port map( a => w_x(n-(16*23) downto n-(16*24)+1), b => w_rp24, sel => w_input_select, s => w_me24);
    M2T1_25: mux_2_to_1 Port map( a => w_x(n-(16*24) downto n-(16*25)+1), b => w_rp25, sel => w_input_select, s => w_me25);
    M2T1_26: mux_2_to_1 Port map( a => w_x(n-(16*25) downto n-(16*26)+1), b => w_rp26, sel => w_input_select, s => w_me26);
    M2T1_27: mux_2_to_1 Port map( a => w_x(n-(16*26) downto n-(16*27)+1), b => w_rp27, sel => w_input_select, s => w_me27);
    M2T1_28: mux_2_to_1 Port map( a => w_x(n-(16*27) downto n-(16*28)+1), b => w_rp28, sel => w_input_select, s => w_me28);
    M2T1_29: mux_2_to_1 Port map( a => w_x(n-(16*28) downto n-(16*29)+1), b => w_rp29, sel => w_input_select, s => w_me29);
    M2T1_30: mux_2_to_1 Port map( a => w_x(n-(16*29) downto n-(16*30)+1), b => w_rp30, sel => w_input_select, s => w_me30);
    M2T1_31: mux_2_to_1 Port map( a => w_x(n-(16*30) downto n-(16*31)+1), b => w_rp31, sel => w_input_select, s => w_me31);
    M2T1_32: mux_2_to_1 Port map( a => w_x(n-(16*31) downto n-(16*32)+1), b => w_rp32, sel => w_input_select, s => w_me32);
    M2T1_33: mux_2_to_1 Port map( a => w_x(n-(16*32) downto n-(16*33)+1), b => w_rp33, sel => w_input_select, s => w_me33);
    M2T1_34: mux_2_to_1 Port map( a => w_x(n-(16*33) downto n-(16*34)+1), b => w_rp34, sel => w_input_select, s => w_me34);
    M2T1_35: mux_2_to_1 Port map( a => w_x(n-(16*34) downto n-(16*35)+1), b => w_rp35, sel => w_input_select, s => w_me35);
    M2T1_36: mux_2_to_1 Port map( a => w_x(n-(16*35) downto n-(16*36)+1), b => w_rp36, sel => w_input_select, s => w_me36);
    M2T1_37: mux_2_to_1 Port map( a => w_x(n-(16*36) downto n-(16*37)+1), b => w_rp37, sel => w_input_select, s => w_me37);
    M2T1_38: mux_2_to_1 Port map( a => w_x(n-(16*37) downto n-(16*38)+1), b => w_rp38, sel => w_input_select, s => w_me38);
    M2T1_39: mux_2_to_1 Port map( a => w_x(n-(16*38) downto n-(16*39)+1), b => w_rp39, sel => w_input_select, s => w_me39);
    M2T1_40: mux_2_to_1 Port map( a => w_x(n-(16*39) downto n-(16*40)+1), b => w_rp40, sel => w_input_select, s => w_me40);
    M2T1_41: mux_2_to_1 Port map( a => w_x(n-(16*40) downto n-(16*41)+1), b => w_rp41, sel => w_input_select, s => w_me41);
    M2T1_42: mux_2_to_1 Port map( a => w_x(n-(16*41) downto n-(16*42)+1), b => w_rp2, sel => w_input_select, s => w_me42);
    M2T1_43: mux_2_to_1 Port map( a => w_x(n-(16*42) downto n-(16*43)+1), b => w_rp43, sel => w_input_select, s => w_me43);
    M2T1_44: mux_2_to_1 Port map( a => w_x(n-(16*43) downto n-(16*44)+1), b => w_rp44, sel => w_input_select, s => w_me44);
    M2T1_45: mux_2_to_1 Port map( a => w_x(n-(16*44) downto n-(16*45)+1), b => w_rp45, sel => w_input_select, s => w_me45);
    M2T1_46: mux_2_to_1 Port map( a => w_x(n-(16*45) downto n-(16*46)+1), b => w_rp46, sel => w_input_select, s => w_me46);
    M2T1_47: mux_2_to_1 Port map( a => w_x(n-(16*46) downto n-(16*47)+1), b => w_rp47, sel => w_input_select, s => w_me47);
    M2T1_48: mux_2_to_1 Port map( a => w_x(n-(16*47) downto n-(16*48)+1), b => w_rp48, sel => w_input_select, s => w_me48);
    M2T1_49: mux_2_to_1 Port map( a => w_x(n-(16*48) downto n-(16*49)+1), b => w_rp49, sel => w_input_select, s => w_me49);
    M2T1_50: mux_2_to_1 Port map( a => w_x(n-(16*49) downto n-(16*50)+1), b => w_rp50, sel => w_input_select, s => w_me50);
    M2T1_51: mux_2_to_1 Port map( a => w_x(n-(16*50) downto n-(16*51)+1), b => w_rp51, sel => w_input_select, s => w_me51);
    M2T1_52: mux_2_to_1 Port map( a => w_x(n-(16*51) downto n-(16*52)+1), b => w_rp52, sel => w_input_select, s => w_me52);
    M2T1_53: mux_2_to_1 Port map( a => w_x(n-(16*52) downto n-(16*53)+1), b => w_rp53, sel => w_input_select, s => w_me53);
    M2T1_54: mux_2_to_1 Port map( a => w_x(n-(16*53) downto n-(16*54)+1), b => w_rp54, sel => w_input_select, s => w_me54);
    M2T1_55: mux_2_to_1 Port map( a => w_x(n-(16*54) downto n-(16*55)+1), b => w_rp55, sel => w_input_select, s => w_me55);
    M2T1_56: mux_2_to_1 Port map( a => w_x(n-(16*55) downto n-(16*56)+1), b => w_rp56, sel => w_input_select, s => w_me56);
    M2T1_57: mux_2_to_1 Port map( a => w_x(n-(16*56) downto n-(16*57)+1), b => w_rp57, sel => w_input_select, s => w_me57);
    M2T1_58: mux_2_to_1 Port map( a => w_x(n-(16*57) downto n-(16*58)+1), b => w_rp58, sel => w_input_select, s => w_me58);
    M2T1_59: mux_2_to_1 Port map( a => w_x(n-(16*58) downto n-(16*59)+1), b => w_rp59, sel => w_input_select, s => w_me59);
    M2T1_60: mux_2_to_1 Port map( a => w_x(n-(16*59) downto n-(16*60)+1), b => w_rp60, sel => w_input_select, s => w_me60);
    M2T1_61: mux_2_to_1 Port map( a => w_x(n-(16*60) downto n-(16*61)+1), b => w_rp61, sel => w_input_select, s => w_me61);
    M2T1_62: mux_2_to_1 Port map( a => w_x(n-(16*61) downto n-(16*62)+1), b => w_rp62, sel => w_input_select, s => w_me62);
    M2T1_63: mux_2_to_1 Port map( a => w_x(n-(16*62) downto n-(16*63)+1), b => w_rp63, sel => w_input_select, s => w_me63);
    M2T1_64: mux_2_to_1 Port map( a => w_x(n-(16*63) downto n-(16*64)+1), b => w_rp64, sel => w_input_select, s => w_me64);
    M2T1_65: mux_2_to_1 Port map( a => w_x(n-(16*64) downto n-(16*65)+1), b => w_rp65, sel => w_input_select, s => w_me65);
    M2T1_66: mux_2_to_1 Port map( a => w_x(n-(16*65) downto n-(16*66)+1), b => w_rp66, sel => w_input_select, s => w_me66);
    M2T1_67: mux_2_to_1 Port map( a => w_x(n-(16*66) downto n-(16*67)+1), b => w_rp67, sel => w_input_select, s => w_me67);
    M2T1_68: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp68, sel => w_input_select, s => w_me68);
    M2T1_69: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp69, sel => w_input_select, s => w_me69);
    M2T1_70: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp70, sel => w_input_select, s => w_me70);
    M2T1_71: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp71, sel => w_input_select, s => w_me71);
    M2T1_72: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp72, sel => w_input_select, s => w_me72);
    M2T1_73: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp73, sel => w_input_select, s => w_me73);
    M2T1_74: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp74, sel => w_input_select, s => w_me74);
    M2T1_75: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp75, sel => w_input_select, s => w_me75);
    M2T1_76: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp76, sel => w_input_select, s => w_me76);
    M2T1_77: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp77, sel => w_input_select, s => w_me77);
    M2T1_78: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp78, sel => w_input_select, s => w_me78);
    M2T1_79: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp79, sel => w_input_select, s => w_me79);
    M2T1_80: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp80, sel => w_input_select, s => w_me80);
    M2T1_81: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp81, sel => w_input_select, s => w_me81);
    M2T1_82: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp82, sel => w_input_select, s => w_me82);
    M2T1_83: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp83, sel => w_input_select, s => w_me83);
    M2T1_84: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp84, sel => w_input_select, s => w_me84);
    M2T1_85: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp85, sel => w_input_select, s => w_me85);
    M2T1_86: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp86, sel => w_input_select, s => w_me86);
    M2T1_87: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp87, sel => w_input_select, s => w_me87);
    M2T1_88: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp88, sel => w_input_select, s => w_me88);
    M2T1_89: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp89, sel => w_input_select, s => w_me89);
    M2T1_90: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp90, sel => w_input_select, s => w_me90);
    M2T1_91: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp91, sel => w_input_select, s => w_me91);
    M2T1_92: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp92, sel => w_input_select, s => w_me92);
    M2T1_93: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp93, sel => w_input_select, s => w_me93);
    M2T1_94: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp94, sel => w_input_select, s => w_me94);
    M2T1_95: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp95, sel => w_input_select, s => w_me95);
    M2T1_96: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp96, sel => w_input_select, s => w_me96);
    M2T1_97: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp97, sel => w_input_select, s => w_me97);
    M2T1_98: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp98, sel => w_input_select, s => w_me98);
    M2T1_99: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp99, sel => w_input_select, s => w_me99);
    M2T1_100: mux_2_to_1 Port map( a => "0000000000000000", b => w_rp100, sel => w_input_select, s => w_me100);
    
    
    w_mp1 <= w_p(n2 downto n2-16+1);
    w_mp2 <= w_p(n2-16 downto n2-(16*2)+1);
    w_mp3 <= w_p(n2-(16*2) downto n2-(16*3)+1);
    w_mp4 <= w_p(n2-(16*3) downto n2-(16*4)+1);
    w_mp5 <= w_p(n2-(16*4) downto n2-(16*5)+1);
    w_mp6 <= w_p(n2-(16*5) downto n2-(16*6)+1);
    w_mp7 <= w_p(n2-(16*6) downto n2-(16*7)+1);
    w_mp8 <= w_p(n2-(16*7) downto n2-(16*8)+1);
    w_mp9 <= w_p(n2-(16*8) downto n2-(16*9)+1);
    w_mp10 <= w_p(n2-(16*9) downto n2-(16*10)+1);
    w_mp11 <= w_p(n2-(16*10) downto n2-(16*11)+1);
    w_mp12 <= w_p(n2-(16*11) downto n2-(16*12)+1);
    w_mp13 <= w_p(n2-(16*12) downto n2-(16*13)+1);
    w_mp14 <= w_p(n2-(16*13) downto n2-(16*14)+1);
    w_mp15 <= w_p(n2-(16*14) downto n2-(16*15)+1);
    w_mp16 <= w_p(n2-(16*15) downto n2-(16*16)+1);
    w_mp17 <= w_p(n2-(16*16) downto n2-(16*17)+1);
    w_mp18 <= w_p(n2-(16*17) downto n2-(16*18)+1);
    w_mp19 <= w_p(n2-(16*18) downto n2-(16*19)+1);
    w_mp20 <= w_p(n2-(16*19) downto n2-(16*20)+1);
    w_mp21 <= w_p(n2-(16*20) downto n2-(16*21)+1);
    w_mp22 <= w_p(n2-(16*21) downto n2-(16*22)+1);
    w_mp23 <= w_p(n2-(16*22) downto n2-(16*23)+1);
    w_mp24 <= w_p(n2-(16*23) downto n2-(16*24)+1);
    w_mp25 <= w_p(n2-(16*24) downto n2-(16*25)+1);
    w_mp26 <= w_p(n2-(16*25) downto n2-(16*26)+1);
    w_mp27 <= w_p(n2-(16*26) downto n2-(16*27)+1);
    w_mp28 <= w_p(n2-(16*27) downto n2-(16*28)+1);
    w_mp29 <= w_p(n2-(16*28) downto n2-(16*29)+1);
    w_mp30 <= w_p(n2-(16*29) downto n2-(16*30)+1);
    w_mp31 <= w_p(n2-(16*30) downto n2-(16*31)+1);
    w_mp32 <= w_p(n2-(16*31) downto n2-(16*32)+1);
    w_mp33 <= w_p(n2-(16*32) downto n2-(16*33)+1);
    w_mp34 <= w_p(n2-(16*33) downto n2-(16*34)+1);
    w_mp35 <= w_p(n2-(16*34) downto n2-(16*35)+1);
    w_mp36 <= w_p(n2-(16*35) downto n2-(16*36)+1);
    w_mp37 <= w_p(n2-(16*36) downto n2-(16*37)+1);
    w_mp38 <= w_p(n2-(16*37) downto n2-(16*38)+1);
    w_mp39 <= w_p(n2-(16*38) downto n2-(16*39)+1);
    w_mp40 <= w_p(n2-(16*39) downto n2-(16*40)+1);
    w_mp41 <= w_p(n2-(16*40) downto n2-(16*41)+1);
    w_mp42 <= w_p(n2-(16*41) downto n2-(16*42)+1);
    w_mp43 <= w_p(n2-(16*42) downto n2-(16*43)+1);
    w_mp44 <= w_p(n2-(16*43) downto n2-(16*44)+1);
    w_mp45 <= w_p(n2-(16*44) downto n2-(16*45)+1);
    w_mp46 <= w_p(n2-(16*45) downto n2-(16*46)+1);
    w_mp47 <= w_p(n2-(16*46) downto n2-(16*47)+1);
    w_mp48 <= w_p(n2-(16*47) downto n2-(16*48)+1);
    w_mp49 <= w_p(n2-(16*48) downto n2-(16*49)+1);
    w_mp50 <= w_p(n2-(16*49) downto n2-(16*50)+1);
    w_mp51 <= w_p(n2-(16*50) downto n2-(16*51)+1);
    w_mp52 <= w_p(n2-(16*51) downto n2-(16*52)+1);
    w_mp53 <= w_p(n2-(16*52) downto n2-(16*53)+1);
    w_mp54 <= w_p(n2-(16*53) downto n2-(16*54)+1);
    w_mp55 <= w_p(n2-(16*54) downto n2-(16*55)+1);
    w_mp56 <= w_p(n2-(16*55) downto n2-(16*56)+1);
    w_mp57 <= w_p(n2-(16*56) downto n2-(16*57)+1);
    w_mp58 <= w_p(n2-(16*57) downto n2-(16*58)+1);
    w_mp59 <= w_p(n2-(16*58) downto n2-(16*59)+1);
    w_mp60 <= w_p(n2-(16*59) downto n2-(16*60)+1);
    w_mp61 <= w_p(n2-(16*60) downto n2-(16*61)+1);
    w_mp62 <= w_p(n2-(16*61) downto n2-(16*62)+1);
    w_mp63 <= w_p(n2-(16*62) downto n2-(16*63)+1);
    w_mp64 <= w_p(n2-(16*63) downto n2-(16*64)+1);
    w_mp65 <= w_p(n2-(16*64) downto n2-(16*65)+1);
    w_mp66 <= w_p(n2-(16*65) downto n2-(16*66)+1);
    w_mp67 <= w_p(n2-(16*66) downto n2-(16*67)+1);
    w_mp68 <= w_p(n2-(16*67) downto n2-(16*68)+1);
    w_mp69 <= w_p(n2-(16*68) downto n2-(16*69)+1);
    w_mp70 <= w_p(n2-(16*69) downto n2-(16*70)+1);
    w_mp71 <= w_p(n2-(16*70) downto n2-(16*71)+1);
    w_mp72 <= w_p(n2-(16*71) downto n2-(16*72)+1);
    w_mp73 <= w_p(n2-(16*72) downto n2-(16*73)+1);
    w_mp74 <= w_p(n2-(16*73) downto n2-(16*74)+1);
    w_mp75 <= w_p(n2-(16*74) downto n2-(16*75)+1);
    w_mp76 <= w_p(n2-(16*75) downto n2-(16*76)+1);
    w_mp77 <= w_p(n2-(16*76) downto n2-(16*77)+1);
    w_mp78 <= w_p(n2-(16*77) downto n2-(16*78)+1);
    w_mp79 <= w_p(n2-(16*78) downto n2-(16*79)+1);
    w_mp80 <= w_p(n2-(16*79) downto n2-(16*80)+1);
    w_mp81 <= w_p(n2-(16*80) downto n2-(16*81)+1);
    w_mp82 <= w_p(n2-(16*81) downto n2-(16*82)+1);
    w_mp83 <= w_p(n2-(16*82) downto n2-(16*83)+1);
    w_mp84 <= w_p(n2-(16*83) downto n2-(16*84)+1);
    w_mp85 <= w_p(n2-(16*84) downto n2-(16*85)+1);
    w_mp86 <= w_p(n2-(16*85) downto n2-(16*86)+1);
    w_mp87 <= w_p(n2-(16*86) downto n2-(16*87)+1);
    w_mp88 <= w_p(n2-(16*87) downto n2-(16*88)+1);
    w_mp89 <= w_p(n2-(16*88) downto n2-(16*89)+1);
    w_mp90 <= w_p(n2-(16*89) downto n2-(16*90)+1);
    w_mp91 <= w_p(n2-(16*90) downto n2-(16*91)+1);
    w_mp92 <= w_p(n2-(16*91) downto n2-(16*92)+1);
    w_mp93 <= w_p(n2-(16*92) downto n2-(16*93)+1);
    w_mp94 <= w_p(n2-(16*93) downto n2-(16*94)+1);
    w_mp95 <= w_p(n2-(16*94) downto n2-(16*95)+1);
    w_mp96 <= w_p(n2-(16*95) downto n2-(16*96)+1);
    w_mp97 <= w_p(n2-(16*96) downto n2-(16*97)+1);
    w_mp98 <= w_p(n2-(16*97) downto n2-(16*98)+1);
    w_mp99 <= w_p(n2-(16*98) downto n2-(16*99)+1);
    w_mp100 <= w_p(n2-(16*99) downto n2-(16*100)+1);
    
    MUL1: mul Port map( a => w_me1, b => w_mp1, p => w_ml1);
    MUL2: mul Port map( a => w_me2, b => w_mp2, p => w_ml2);
    MUl3: mul Port map( a => w_me3, b => w_mp3, p => w_ml3);
    MUL4: mul Port map( a => w_me4, b => w_mp4, p => w_ml4);
    MUL5: mul Port map( a => w_me5, b => w_mp5, p => w_ml5);
    MUL6: mul Port map( a => w_me6, b => w_mp6, p => w_ml6);
    MUL7: mul Port map( a => w_me7, b => w_mp7, p => w_ml7);
    MUL8: mul Port map( a => w_me8, b => w_mp8, p => w_ml8);
    MUL9: mul Port map( a => w_me9, b => w_mp9, p => w_ml9);
    MUL0: mul Port map( a => w_me10, b => w_mp10, p => w_ml10);
    MUL11: mul Port map( a => w_me11, b => w_mp11, p => w_ml11);
    MUL12: mul Port map( a => w_me12, b => w_mp12, p => w_ml12);
    MUl13: mul Port map( a => w_me13, b => w_mp13, p => w_ml13);
    MUL14: mul Port map( a => w_me14, b => w_mp14, p => w_ml14);
    MUL15: mul Port map( a => w_me15, b => w_mp15, p => w_ml15);
    MUL16: mul Port map( a => w_me16, b => w_mp16, p => w_ml16);
    MUL17: mul Port map( a => w_me17, b => w_mp17, p => w_ml17);
    MUL18: mul Port map( a => w_me18, b => w_mp18, p => w_ml18);
    MUL19: mul Port map( a => w_me19, b => w_mp19, p => w_ml19);
    MUL20: mul Port map( a => w_me20, b => w_mp20, p => w_ml20);
    MUL21: mul Port map( a => w_me21, b => w_mp21, p => w_ml21);
    MUL22: mul Port map( a => w_me22, b => w_mp22, p => w_ml22);
    MUl23: mul Port map( a => w_me23, b => w_mp23, p => w_ml23);
    MUL24: mul Port map( a => w_me24, b => w_mp24, p => w_ml24);
    MUL25: mul Port map( a => w_me25, b => w_mp25, p => w_ml25);
    MUL26: mul Port map( a => w_me26, b => w_mp26, p => w_ml26);
    MUL27: mul Port map( a => w_me27, b => w_mp27, p => w_ml27);
    MUL28: mul Port map( a => w_me28, b => w_mp28, p => w_ml28);
    MUL29: mul Port map( a => w_me29, b => w_mp29, p => w_ml29);
    MUL30: mul Port map( a => w_me30, b => w_mp30, p => w_ml30);
    MUL31: mul Port map( a => w_me31, b => w_mp31, p => w_ml31);
    MUL32: mul Port map( a => w_me32, b => w_mp32, p => w_ml32);
    MUl33: mul Port map( a => w_me33, b => w_mp33, p => w_ml33);
    MUL34: mul Port map( a => w_me34, b => w_mp34, p => w_ml34);
    MUL35: mul Port map( a => w_me35, b => w_mp35, p => w_ml35);
    MUL36: mul Port map( a => w_me36, b => w_mp36, p => w_ml36);
    MUL37: mul Port map( a => w_me37, b => w_mp37, p => w_ml37);
    MUL38: mul Port map( a => w_me38, b => w_mp38, p => w_ml38);
    MUL39: mul Port map( a => w_me39, b => w_mp39, p => w_ml39);
    MUL40: mul Port map( a => w_me40, b => w_mp40, p => w_ml40);
    MUL41: mul Port map( a => w_me41, b => w_mp41, p => w_ml41);
    MUL42: mul Port map( a => w_me42, b => w_mp42, p => w_ml42);
    MUl43: mul Port map( a => w_me43, b => w_mp43, p => w_ml43);
    MUL44: mul Port map( a => w_me44, b => w_mp44, p => w_ml44);
    MUL45: mul Port map( a => w_me45, b => w_mp45, p => w_ml45);
    MUL46: mul Port map( a => w_me46, b => w_mp46, p => w_ml46);
    MUL47: mul Port map( a => w_me47, b => w_mp47, p => w_ml47);
    MUL48: mul Port map( a => w_me48, b => w_mp48, p => w_ml48);
    MUL49: mul Port map( a => w_me49, b => w_mp49, p => w_ml49);
    MUL50: mul Port map( a => w_me50, b => w_mp50, p => w_ml50);
    MUL51: mul Port map( a => w_me51, b => w_mp51, p => w_ml51);
    MUL52: mul Port map( a => w_me52, b => w_mp52, p => w_ml52);
    MUl53: mul Port map( a => w_me53, b => w_mp53, p => w_ml53);
    MUL54: mul Port map( a => w_me54, b => w_mp54, p => w_ml54);
    MUL55: mul Port map( a => w_me55, b => w_mp55, p => w_ml55);
    MUL56: mul Port map( a => w_me56, b => w_mp56, p => w_ml56);
    MUL57: mul Port map( a => w_me57, b => w_mp57, p => w_ml57);
    MUL58: mul Port map( a => w_me58, b => w_mp58, p => w_ml58);
    MUL59: mul Port map( a => w_me59, b => w_mp59, p => w_ml59);
    MUL60: mul Port map( a => w_me60, b => w_mp60, p => w_ml60);
    MUL61: mul Port map( a => w_me61, b => w_mp61, p => w_ml61);
    MUL62: mul Port map( a => w_me62, b => w_mp62, p => w_ml62);
    MUl63: mul Port map( a => w_me63, b => w_mp63, p => w_ml63);
    MUL64: mul Port map( a => w_me64, b => w_mp64, p => w_ml64);
    MUL65: mul Port map( a => w_me65, b => w_mp65, p => w_ml65);
    MUL66: mul Port map( a => w_me66, b => w_mp66, p => w_ml66);
    MUL67: mul Port map( a => w_me67, b => w_mp67, p => w_ml67);
    MUL68: mul Port map( a => w_me68, b => w_mp68, p => w_ml68);
    MUL69: mul Port map( a => w_me69, b => w_mp69, p => w_ml69);
    MUL70: mul Port map( a => w_me70, b => w_mp70, p => w_ml70);
    MUL71: mul Port map( a => w_me71, b => w_mp71, p => w_ml71);
    MUL72: mul Port map( a => w_me72, b => w_mp72, p => w_ml72);
    MUl73: mul Port map( a => w_me73, b => w_mp73, p => w_ml73);
    MUL74: mul Port map( a => w_me74, b => w_mp74, p => w_ml74);
    MUL75: mul Port map( a => w_me75, b => w_mp75, p => w_ml75);
    MUL76: mul Port map( a => w_me76, b => w_mp76, p => w_ml76);
    MUL77: mul Port map( a => w_me77, b => w_mp77, p => w_ml77);
    MUL78: mul Port map( a => w_me78, b => w_mp78, p => w_ml78);
    MUL79: mul Port map( a => w_me79, b => w_mp79, p => w_ml79);
    MUL80: mul Port map( a => w_me80, b => w_mp80, p => w_ml80);
    MUL81: mul Port map( a => w_me81, b => w_mp81, p => w_ml81);
    MUL82: mul Port map( a => w_me82, b => w_mp82, p => w_ml82);
    MUl83: mul Port map( a => w_me83, b => w_mp83, p => w_ml83);
    MUL84: mul Port map( a => w_me84, b => w_mp84, p => w_ml84);
    MUL85: mul Port map( a => w_me85, b => w_mp85, p => w_ml85);
    MUL86: mul Port map( a => w_me86, b => w_mp86, p => w_ml86);
    MUL87: mul Port map( a => w_me87, b => w_mp87, p => w_ml87);
    MUL88: mul Port map( a => w_me88, b => w_mp88, p => w_ml88);
    MUL89: mul Port map( a => w_me89, b => w_mp89, p => w_ml89);
    MUL90: mul Port map( a => w_me90, b => w_mp90, p => w_ml90);
    MUL91: mul Port map( a => w_me91, b => w_mp91, p => w_ml91);
    MUL92: mul Port map( a => w_me92, b => w_mp92, p => w_ml92);
    MUl93: mul Port map( a => w_me93, b => w_mp93, p => w_ml93);
    MUL94: mul Port map( a => w_me94, b => w_mp94, p => w_ml94);
    MUL95: mul Port map( a => w_me95, b => w_mp95, p => w_ml95);
    MUL96: mul Port map( a => w_me96, b => w_mp96, p => w_ml96);
    MUL97: mul Port map( a => w_me97, b => w_mp97, p => w_ml97);
    MUL98: mul Port map( a => w_me98, b => w_mp98, p => w_ml98);
    MUL99: mul Port map( a => w_me99, b => w_mp99, p => w_ml99);
    MUL100: mul Port map( a => w_me100, b => w_mp100, p => w_ml100);
    
    REGM1: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml1, q => w_mlr1);
    REGM2: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml2, q => w_mlr2);
    REGM3: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml3, q => w_mlr3);
    REGM4: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml4, q => w_mlr4);
    REGM5: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml5, q => w_mlr5);
    REGM6: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml6, q => w_mlr6);
    REGM7: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml7, q => w_mlr7);
    REGM8: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml8, q => w_mlr8);
    REGM9: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml9, q => w_mlr9);
    REGM10: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml10, q => w_mlr10);
    REGM11: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml11, q => w_mlr11);
    REGM12: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml12, q => w_mlr12);
    REGM13: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml13, q => w_mlr13);
    REGM14: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml14, q => w_mlr14);
    REGM15: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml15, q => w_mlr15);
    REGM16: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml16, q => w_mlr16);
    REGM17: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml17, q => w_mlr17);
    REGM18: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml18, q => w_mlr18);
    REGM19: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml19, q => w_mlr19);
    REGM20: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml20, q => w_mlr20);
    REGM21: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml21, q => w_mlr21);
    REGM22: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml22, q => w_mlr22);
    REGM23: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml23, q => w_mlr23);
    REGM24: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml24, q => w_mlr24);
    REGM25: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml25, q => w_mlr25);
    REGM26: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml26, q => w_mlr26);
    REGM27: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml27, q => w_mlr27);
    REGM28: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml28, q => w_mlr28);
    REGM29: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml29, q => w_mlr29);
    REGM30: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml30, q => w_mlr30);
    REGM31: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml31, q => w_mlr31);
    REGM32: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml32, q => w_mlr32);
    REGM33: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml33, q => w_mlr33);
    REGM34: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml34, q => w_mlr34);
    REGM35: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml35, q => w_mlr35);
    REGM36: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml36, q => w_mlr36);
    REGM37: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml37, q => w_mlr37);
    REGM38: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml38, q => w_mlr38);
    REGM39: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml39, q => w_mlr39);
    REGM40: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml40, q => w_mlr40);
    REGM41: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml41, q => w_mlr41);
    REGM42: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml42, q => w_mlr42);
    REGM43: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml43, q => w_mlr43);
    REGM44: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml44, q => w_mlr44);
    REGM45: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml45, q => w_mlr45);
    REGM46: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml46, q => w_mlr46);
    REGM47: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml47, q => w_mlr47);
    REGM48: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml48, q => w_mlr48);
    REGM49: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml49, q => w_mlr49);
    REGM50: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml50, q => w_mlr50);
    REGM51: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml51, q => w_mlr51);
    REGM52: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml52, q => w_mlr52);
    REGM53: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml53, q => w_mlr53);
    REGM54: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml54, q => w_mlr54);
    REGM55: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml55, q => w_mlr55);
    REGM56: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml56, q => w_mlr56);
    REGM57: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml57, q => w_mlr57);
    REGM58: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml58, q => w_mlr58);
    REGM59: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml59, q => w_mlr59);
    REGM60: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml60, q => w_mlr60);
    REGM61: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml61, q => w_mlr61);
    REGM62: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml62, q => w_mlr62);
    REGM63: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml63, q => w_mlr63);
    REGM64: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml64, q => w_mlr64);
    REGM65: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml65, q => w_mlr65);
    REGM66: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml66, q => w_mlr66);
    REGM67: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml67, q => w_mlr67);
    REGM68: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml68, q => w_mlr68);
    REGM69: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml69, q => w_mlr69);
    REGM70: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml70, q => w_mlr70);
    REGM71: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml71, q => w_mlr71);
    REGM72: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml72, q => w_mlr72);
    REGM73: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml73, q => w_mlr73);
    REGM74: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml74, q => w_mlr74);
    REGM75: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml75, q => w_mlr75);
    REGM76: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml76, q => w_mlr76);
    REGM77: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml77, q => w_mlr77);
    REGM78: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml78, q => w_mlr78);
    REGM79: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml79, q => w_mlr79);
    REGM80: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml80, q => w_mlr80);
    REGM81: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml81, q => w_mlr81);
    REGM82: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml82, q => w_mlr82);
    REGM83: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml83, q => w_mlr83);
    REGM84: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml84, q => w_mlr84);
    REGM85: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml85, q => w_mlr85);
    REGM86: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml86, q => w_mlr86);
    REGM87: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml87, q => w_mlr87);
    REGM88: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml88, q => w_mlr88);
    REGM89: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml89, q => w_mlr89);
    REGM90: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml90, q => w_mlr90);
    REGM91: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml91, q => w_mlr91);
    REGM92: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml92, q => w_mlr92);
    REGM93: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml93, q => w_mlr93);
    REGM94: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml94, q => w_mlr94);
    REGM95: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml95, q => w_mlr95);
    REGM96: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml96, q => w_mlr96);
    REGM97: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml97, q => w_mlr97);
    REGM98: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml98, q => w_mlr98);
    REGM99: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml99, q => w_mlr99);
    REGM100: register_n_bits generic map( n =>32) Port map( clk => clk_int, rst=>rst, d =>w_ml100, q => w_mlr100);
    REGSESGO: register_n_bits generic map( n =>32) Port map( clk => clk, rst=>rst, d => w_ses, q => w_rses);

    U10: adder_100_inputs_n_bits  port map(
    input_1 => w_mlr1,
    input_2 => w_mlr2,
    input_3 => w_mlr3,
    input_4 => w_mlr4,
    input_5 => w_mlr5,
    input_6 => w_mlr6,
    input_7 => w_mlr7,
    input_8 => w_mlr8,
    input_9 => w_mlr9,
    input_10 => w_mlr10,
    input_11 => w_mlr11,
    input_12 => w_mlr12,
    input_13 => w_mlr13,
    input_14 => w_mlr14,
    input_15 => w_mlr15,
    input_16 => w_mlr16,
    input_17 => w_mlr17,
    input_18 => w_mlr18,
    input_19 => w_mlr19,
    input_20 => w_mlr20,
    input_21 => w_mlr21,
    input_22 => w_mlr22,
    input_23 => w_mlr23,
    input_24 => w_mlr24,
    input_25 => w_mlr25,
    input_26 => w_mlr26,
    input_27 => w_mlr27,
    input_28 => w_mlr28,
    input_29 => w_mlr29,
    input_30 => w_mlr30,
    input_31 => w_mlr31,
    input_32 => w_mlr32,
    input_33 => w_mlr33,
    input_34 => w_mlr34,
    input_35 => w_mlr35,
    input_36 => w_mlr36,
    input_37 => w_mlr37,
    input_38 => w_mlr38,
    input_39 => w_mlr39,
    input_40 => w_mlr40,
    input_41 => w_mlr41,
    input_42 => w_mlr42,
    input_43 => w_mlr43,
    input_44 => w_mlr44,
    input_45 => w_mlr45,
    input_46 => w_mlr46,
    input_47 => w_mlr47,
    input_48 => w_mlr48,
    input_49 => w_mlr49,
    input_50 => w_mlr50,
    input_51 => w_mlr51,
    input_52 => w_mlr52,
    input_53 => w_mlr53,
    input_54 => w_mlr54,
    input_55 => w_mlr55,
    input_56 => w_mlr56,
    input_57 => w_mlr57,
    input_58 => w_mlr58,
    input_59 => w_mlr59,
    input_60 => w_mlr60,
    input_61 => w_mlr61,
    input_62 => w_mlr62,
    input_63 => w_mlr63,
    input_64 => w_mlr64,
    input_65 => w_mlr65,
    input_66 => w_mlr66,
    input_67 => w_mlr67,
    input_68 => w_mlr68,
    input_69 => w_mlr69,
    input_70 => w_mlr70,
    input_71 => w_mlr71,
    input_72 => w_mlr72,
    input_73 => w_mlr73,
    input_74 => w_mlr74,
    input_75 => w_mlr75,
    input_76 => w_mlr76,
    input_77 => w_mlr77,
    input_78 => w_mlr78,
    input_79 => w_mlr79,
    input_80 => w_mlr80,
    input_81 => w_mlr81,
    input_82 => w_mlr82,
    input_83 => w_mlr83,
    input_84 => w_mlr84,
    input_85 => w_mlr85,
    input_86 => w_mlr86,
    input_87 => w_mlr87,
    input_88 => w_mlr88,
    input_89 => w_mlr89,
    input_90 => w_mlr90,
    input_91 => w_mlr91,
    input_92 => w_mlr92,
    input_93 => w_mlr93,
    input_94 => w_mlr94,
    input_95 => w_mlr95,
    input_96 => w_mlr96,
    input_97 => w_mlr97,
    input_98 => w_mlr98,
    input_99 => w_mlr99,
    input_100 => w_mlr100,
    bias => w_rses,
    sum => w_sum);

   
    U11: demux_1_to_2 Port map( 
    e => w_sum,
    sel => w_weight_select(1),
    s1 => w_demuxs1,
    s2 => w_demuxs2);
    
    U12: relu Port map( 
    x => w_demuxs1,
    y => w_relu);
    
    U13: register_bank Port map( 
    clk => clk_int,
    rst => w_rest_f_end,
    ld => w_ld_reg,
    add => w_cta,
    d => w_relu(23 downto 8),
    r0 => w_ra1, r1 => w_ra2, r2 => w_ra3, r3 => w_ra4, r4 => w_ra5, r5 => w_ra6, r6 => w_ra7, r7 => w_ra8, r8 => w_ra9, r9 => w_ra10,
    r10 => w_ra11, r11 => w_ra12, r12 => w_ra13, r13 => w_ra14, r14 => w_ra15, r15 => w_ra16, r16 => w_ra17, r17 => w_ra18, r18 => w_ra19, r19 => w_ra20,
    r20 => w_ra21, r21 => w_ra22, r22 => w_ra23, r23 => w_ra24, r24 => w_ra25, r25 => w_ra26, r26 => w_ra27, r27 => w_ra28, r28 => w_ra29, r29 => w_ra30,
    r30 => w_ra31, r31 => w_ra32, r32 => w_ra33, r33 => w_ra34, r34 => w_ra35, r35 => w_ra36, r36 => w_ra37, r37 => w_ra38, r38 => w_ra39, r39 => w_ra40,
    r40 => w_ra41, r41 => w_ra42, r42 => w_ra43, r43 => w_ra44, r44 => w_ra45, r45 => w_ra46, r46 => w_ra47, r47 => w_ra48, r48 => w_ra49, r49 => w_ra50,
    r50 => w_ra51, r51 => w_ra52, r52 => w_ra53, r53 => w_ra54, r54 => w_ra55, r55 => w_ra56, r56 => w_ra57, r57 => w_ra58, r58 => w_ra59, r59 => w_ra60,
    r60 => w_ra61, r61 => w_ra62, r62 => w_ra63, r63 => w_ra64, r64 => w_ra65, r65 => w_ra66, r66 => w_ra67, r67 => w_ra68, r68 => w_ra69, r69 => w_ra70,
    r70 => w_ra71, r71 => w_ra72, r72 => w_ra73, r73 => w_ra74, r74 => w_ra75, r75 => w_ra76, r76 => w_ra77, r77 => w_ra78, r78 => w_ra79, r79 => w_ra80,
    r80 => w_ra81, r81 => w_ra82, r82 => w_ra83, r83 => w_ra84, r84 => w_ra85, r85 => w_ra86, r86 => w_ra87, r87 => w_ra88, r88 => w_ra89, r89 => w_ra90,
    r90 => w_ra91, r91 => w_ra92, r92 => w_ra93, r93 => w_ra94, r94 => w_ra95, r95 => w_ra96, r96 => w_ra97, r97 => w_ra98, r98 => w_ra99, r99 => w_ra100);

    U14: previous_register_bank Port map( 
    clk => clk_int,
    rst => w_rest_f_end,
    ld => w_layer_ok,
    d0 => w_ra1, d1 => w_ra2, d2 => w_ra3, d3 => w_ra4, d4 => w_ra5, d5 => w_ra6, d6 => w_ra7, d7 => w_ra8, d8 => w_ra9, d9 => w_ra10,
    d10 => w_ra11, d11 => w_ra12, d12 => w_ra13, d13 => w_ra14, d14 => w_ra15, d15 => w_ra16, d16 => w_ra17, d17 => w_ra18, d18 => w_ra19, d19 => w_ra20,
    d20 => w_ra21, d21 => w_ra22, d22 => w_ra23, d23 => w_ra24, d24 => w_ra25, d25 => w_ra26, d26 => w_ra27, d27 => w_ra28, d28 => w_ra29, d29 => w_ra30,
    d30 => w_ra31, d31 => w_ra32, d32 => w_ra33, d33 => w_ra34, d34 => w_ra35, d35 => w_ra36, d36 => w_ra37, d37 => w_ra38, d38 => w_ra39, d39 => w_ra40,
    d40 => w_ra41, d41 => w_ra42, d42 => w_ra43, d43 => w_ra44, d44 => w_ra45, d45 => w_ra46, d46 => w_ra47, d47 => w_ra48, d48 => w_ra49, d49 => w_ra50,
    d50 => w_ra51, d51 => w_ra52, d52 => w_ra53, d53 => w_ra54, d54 => w_ra55, d55 => w_ra56, d56 => w_ra57, d57 => w_ra58, d58 => w_ra59, d59 => w_ra60,
    d60 => w_ra61, d61 => w_ra62, d62 => w_ra63, d63 => w_ra64, d64 => w_ra65, d65 => w_ra66, d66 => w_ra67, d67 => w_ra68, d68 => w_ra69, d69 => w_ra70,
    d70 => w_ra71, d71 => w_ra72, d72 => w_ra73, d73 => w_ra74, d74 => w_ra75, d75 => w_ra76, d76 => w_ra77, d77 => w_ra78, d78 => w_ra79, d79 => w_ra80,
    d80 => w_ra81, d81 => w_ra82, d82 => w_ra83, d83 => w_ra84, d84 => w_ra85, d85 => w_ra86, d86 => w_ra87, d87 => w_ra88, d88 => w_ra89, d89 => w_ra90,
    d90 => w_ra91, d91 => w_ra92, d92 => w_ra93, d93 => w_ra94, d94 => w_ra95, d95 => w_ra96, d96 => w_ra97, d97 => w_ra98, d98 => w_ra99, d99 => w_ra100,
    r0 => w_rp1, r1 => w_rp2, r2 => w_rp3, r3 => w_rp4, r4 => w_rp5, r5 => w_rp6, r6 => w_rp7, r7 => w_rp8, r8 => w_rp9, r9 => w_rp10,
    r10 => w_rp11, r11 => w_rp12, r12 => w_rp13, r13 => w_rp14, r14 => w_rp15, r15 => w_rp16, r16 => w_rp17, r17 => w_rp18, r18 => w_rp19, r19 => w_rp20,
    r20 => w_rp21, r21 => w_rp22, r22 => w_rp23, r23 => w_rp24, r24 => w_rp25, r25 => w_rp26, r26 => w_rp27, r27 => w_rp28, r28 => w_rp29, r29 => w_rp30,
    r30 => w_rp31, r31 => w_rp32, r32 => w_rp33, r33 => w_rp34, r34 => w_rp35, r35 => w_rp36, r36 => w_rp37, r37 => w_rp38, r38 => w_rp39, r39 => w_rp40,
    r40 => w_rp41, r41 => w_rp42, r42 => w_rp43, r43 => w_rp44, r44 => w_rp45, r45 => w_rp46, r46 => w_rp47, r47 => w_rp48, r48 => w_rp49, r49 => w_rp50,
    r50 => w_rp51, r51 => w_rp52, r52 => w_rp53, r53 => w_rp54, r54 => w_rp55, r55 => w_rp56, r56 => w_rp57, r57 => w_rp58, r58 => w_rp59, r59 => w_rp60,
    r60 => w_rp61, r61 => w_rp62, r62 => w_rp63, r63 => w_rp64, r64 => w_rp65, r65 => w_rp66, r66 => w_rp67, r67 => w_rp68, r68 => w_rp69, r69 => w_rp70,
    r70 => w_rp71, r71 => w_rp72, r72 => w_rp73, r73 => w_rp74, r74 => w_rp75, r75 => w_rp76, r76 => w_rp77, r77 => w_rp78, r78 => w_rp79, r79 => w_rp80,
    r80 => w_rp81, r81 => w_rp82, r82 => w_rp83, r83 => w_rp84, r84 => w_rp85, r85 => w_rp86, r86 => w_rp87, r87 => w_rp88, r88 => w_rp89, r89 => w_rp90,
    r90 => w_rp91, r91 => w_rp92, r92 => w_rp93, r93 => w_rp94, r94 => w_rp95, r95 => w_rp96, r96 => w_rp97, r97 => w_rp98, r98 => w_rp99, r99 => w_rp100);
    
    U15: output_register_bank Port map( 
    clk => clk_int,
    rst => rst,
    ld => w_ok,
    add => w_cta,
    d => w_demuxs2(23 downto 8),
    r0 => w_rs1,
    r1 => w_rs2,
    r2 => w_rs3,
    r3 => w_rs4,
    r4 => w_rs5,
    r5 => w_rs6,
    r6 => w_rs7,
    r7 => w_rs8,
    r8 => w_rs9,
    r9 => w_rs10);
    
    U16: max_finder Port map( 
    start => w_f_end,
    x0 => w_rs1,
    x1 => w_rs2,
    x2 => w_rs3,
    x3 => w_rs4,
    x4 => w_rs5,
    x5 => w_rs6,
    x6 => w_rs7,
    x7 => w_rs8,
    x8 => w_rs9,
    x9 => w_rs10,
    y => y);
    
    --y<=y_int(3 downto 0);
    
    f_end <= w_f_end;
end Behavioral;
