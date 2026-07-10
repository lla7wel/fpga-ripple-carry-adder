-- 4-bit ripple-carry adder built from four full_adder instances.
-- The carry-out of each stage feeds the carry-in of the next more
-- significant stage: Cin -> FA0 -> c01 -> FA1 -> c12 -> FA2 -> c23 -> FA3 -> Cout.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ripple_adder is
    Port (
        A    : in  STD_LOGIC_VECTOR (3 downto 0);
        B    : in  STD_LOGIC_VECTOR (3 downto 0);
        Cin  : in  STD_LOGIC;
        S    : out STD_LOGIC_VECTOR (3 downto 0);
        Cout : out STD_LOGIC
    );
end ripple_adder;

architecture Behavioral of ripple_adder is
    component full_adder
        Port (
            A    : in  STD_LOGIC;
            B    : in  STD_LOGIC;
            Cin  : in  STD_LOGIC;
            S    : out STD_LOGIC;
            Cout : out STD_LOGIC
        );
    end component;

    signal c01, c12, c23 : STD_LOGIC;
begin
    FA0: full_adder Port map (A(0), B(0), Cin, S(0), c01);
    FA1: full_adder Port map (A(1), B(1), c01, S(1), c12);
    FA2: full_adder Port map (A(2), B(2), c12, S(2), c23);
    FA3: full_adder Port map (A(3), B(3), c23, S(3), Cout);
end Behavioral;
