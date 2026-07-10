-- Self-checking testbench for the 1-bit full adder: walks the complete
-- truth table (the eight rows verified on the Basys 3 board) and asserts
-- both outputs for every row. Fails the simulation on any mismatch.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity full_adder_check_tb is
end full_adder_check_tb;

architecture test of full_adder_check_tb is
    signal a, b, cin, s, cout : STD_LOGIC := '0';
begin
    uut: entity work.full_adder port map (A => a, B => b, Cin => cin, S => s, Cout => cout);

    check: process
        variable bits : unsigned(2 downto 0);
        variable expected_sum : integer;
    begin
        for i in 0 to 7 loop
            bits := to_unsigned(i, 3);
            cin <= bits(2); b <= bits(1); a <= bits(0);
            wait for 10 ns;
            expected_sum := i mod 2 + (i / 2) mod 2 + i / 4;   -- A + B + Cin
            assert (s = '1') = (expected_sum mod 2 = 1)
                report "S wrong for Cin B A = " & integer'image(i) severity failure;
            assert (cout = '1') = (expected_sum >= 2)
                report "Cout wrong for Cin B A = " & integer'image(i) severity failure;
        end loop;
        report "full_adder: all 8 truth-table rows verified." severity note;
        wait;
    end process;
end test;
