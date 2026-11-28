----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 20.03.2025 13:39:14
-- Design Name: 
-- Module Name: adder_100_inputs_n_bits - Behavioral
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

entity adder_100_inputs_n_bits is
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
--    c_out: out STD_LOGIC);
end adder_100_inputs_n_bits;

architecture Behavioral of adder_100_inputs_n_bits is

    signal e1i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e2i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e3i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e4i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e5i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e6i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e7i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e8i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e9i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e10i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e11i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e12i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e13i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e14i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e15i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e16i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e17i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e18i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e19i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e20i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e21i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e22i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e23i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e24i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e25i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e26i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e27i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e28i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e29i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e30i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e31i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e32i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e33i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e34i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e35i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e36i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e37i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e38i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e39i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e40i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e41i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e42i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e43i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e44i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e45i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e46i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e47i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e48i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e49i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e50i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e51i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e52i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e53i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e54i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e55i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e56i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e57i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e58i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e59i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e60i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e61i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e62i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e63i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e64i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e65i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e66i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e67i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e68i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e69i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e70i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e71i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e72i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e73i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e74i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e75i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e76i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e77i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e78i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e79i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e80i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e81i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e82i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e83i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e84i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e85i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e86i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e87i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e88i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e89i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e90i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e91i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e92i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e93i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e94i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e95i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e96i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e97i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e98i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e99i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal e100i: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal bias_internal: STD_LOGIC_VECTOR ( n-1 downto 0 );
    signal sum_internal: STD_LOGIC_VECTOR ( n-1 downto 0 );
    
begin
    e1i <= input_1; e2i <= input_2; e3i <= input_3; e4i <= input_4; e5i <= input_5; e6i <= input_6; e7i <= input_7; e8i <= input_8; e9i <= input_9; e10i <= input_10;
    e11i <= input_11; e12i <= input_12; e13i <= input_13; e14i <= input_14; e15i <= input_15; e16i <= input_16; e17i <= input_17; e18i <= input_18; e19i <= input_19; e20i <= input_20;
    e21i <= input_21; e22i <= input_22; e23i <= input_23; e24i <= input_24; e25i <= input_25; e26i <= input_26; e27i <= input_27; e28i <= input_28; e29i <= input_29; e30i <= input_30;
    e31i <= input_31; e32i <= input_32; e33i <= input_33; e34i <= input_34; e35i <= input_35; e36i <= input_36; e37i <= input_37; e38i <= input_38; e39i <= input_39; e40i <= input_40;
    e41i <= input_41; e42i <= input_42; e43i <= input_43; e44i <= input_44; e45i <= input_45; e46i <= input_46; e47i <= input_47; e48i <= input_48; e49i <= input_49; e50i <= input_50;
    e51i <= input_51; e52i <= input_52; e53i <= input_53; e54i <= input_54; e55i <= input_55; e56i <= input_56; e57i <= input_57; e58i <= input_58; e59i <= input_59; e60i <= input_60;
    e61i <= input_61; e62i <= input_62; e63i <= input_63; e64i <= input_64; e65i <= input_65; e66i <= input_66; e67i <= input_67; e68i <= input_68; e69i <= input_69; e70i <= input_70;
    e71i <= input_71; e72i <= input_72; e73i <= input_73; e74i <= input_74; e75i <= input_75; e76i <= input_76; e77i <= input_77; e78i <= input_78; e79i <= input_79; e80i <= input_80;
    e81i <= input_81; e82i <= input_82; e83i <= input_83; e84i <= input_84; e85i <= input_85; e86i <= input_86; e87i <= input_87; e88i <= input_88; e89i <= input_89; e90i <= input_90;
    e91i <= input_91; e92i <= input_92; e93i <= input_93; e94i <= input_94; e95i <= input_95; e96i <= input_96; e97i <= input_97; e98i <= input_98; e99i <= input_99; e100i <= input_100;
    bias_internal <= bias;
    
    summation_process: process(bias_internal, e1i, e2i, e3i, e4i, e5i, e6i, e7i, e8i, e9i, e10i, e11i, e12i, e13i, e14i, e15i, e16i, e17i, e18i, e19i, e20i, e21i, e22i, e23i, e24i, e25i, e26i, e27i, e28i, e29i, e30i, e31i, e32i, e33i, e34i, e35i, e36i, e37i, e38i, e39i, e40i, e41i, e42i, e43i, e44i, e45i, e46i, e47i, e48i, e49i, e50i,
                     e51i, e52i, e53i, e54i, e55i, e56i, e57i, e58i, e59i, e60i, e61i, e62i, e63i, e64i, e65i, e66i, e67i, e68i, e69i, e70i, e71i, e72i, e73i, e74i, e75i, e76i, e77i, e78i, e79i, e80i, e81i, e82i, e83i, e84i, e85i, e86i, e87i, e88i, e89i, e90i, e91i, e92i, e93i, e94i, e95i, e96i, e97i, e98i, e99i, e100i)
    begin

    sum_internal <= std_logic_vector(signed(e1i) + signed(e2i) + signed(e3i) + signed(e4i) + signed(e5i) + signed(e6i) + signed(e7i) + signed(e8i) + signed(e9i) + signed(e10i) 
    + signed(e11i) + signed(e12i) + signed(e13i) + signed(e14i) + signed(e15i) + signed(e16i) + signed(e17i) + signed(e18i) + signed(e19i) + signed(e20i)
    + signed(e21i) + signed(e22i) + signed(e23i) + signed(e24i) + signed(e25i) + signed(e26i) + signed(e27i) + signed(e28i) + signed(e29i) + signed(e30i)
    + signed(e31i) + signed(e32i) + signed(e33i) + signed(e34i) + signed(e35i) + signed(e36i) + signed(e37i) + signed(e38i) + signed(e39i) + signed(e40i)
    + signed(e41i) + signed(e42i) + signed(e43i) + signed(e44i) + signed(e45i) + signed(e46i) + signed(e47i) + signed(e48i) + signed(e49i) + signed(e50i)
    + signed(e51i) + signed(e52i) + signed(e53i) + signed(e54i) + signed(e55i) + signed(e56i) + signed(e57i) + signed(e58i) + signed(e59i) + signed(e60i)
    + signed(e61i) + signed(e62i) + signed(e63i) + signed(e64i) + signed(e65i) + signed(e66i) + signed(e67i) + signed(e68i) + signed(e69i) + signed(e70i)
    + signed(e71i) + signed(e72i) + signed(e73i) + signed(e74i) + signed(e75i) + signed(e76i) + signed(e77i) + signed(e78i) + signed(e79i) + signed(e80i)
    + signed(e81i) + signed(e82i) + signed(e83i) + signed(e84i) + signed(e85i) + signed(e86i) + signed(e87i) + signed(e88i) + signed(e89i) + signed(e90i)
    + signed(e91i) + signed(e92i) + signed(e93i) + signed(e94i) + signed(e95i) + signed(e96i) + signed(e97i) + signed(e98i) + signed(e99i) + signed(e100i)
    + signed(bias_internal));
   end process;

   sum <= sum_internal;--(n-1 downto 0);

end Behavioral;
