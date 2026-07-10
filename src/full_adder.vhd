-- 1-bit full adder.
--   S    = A xor B xor Cin
--   Cout = (Cin and (A or B)) or (A and B)
-- The carry expression is the standard majority function factored to share
-- the (A or B) term.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        Cin  : in  STD_LOGIC;
        S    : out STD_LOGIC;
        Cout : out STD_LOGIC
    );
end full_adder;

architecture Behavioral of full_adder is
begin
    S    <= A xor B xor Cin;
    Cout <= (Cin and (A or B)) or (A and B);
end Behavioral;
