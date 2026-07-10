-- Self-checking testbench for the 4-bit ripple-carry adder.
--
-- Phase 1 replays the ten vectors from the lab results table and asserts the
-- recorded {Cout, S} for each. Phase 2 sweeps all 512 input combinations
-- (A x B x Cin) and checks the 5-bit result against numeric addition, so the
-- carry chain is verified exhaustively, not just on samples.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ripple_adder_check_tb is
end ripple_adder_check_tb;

architecture test of ripple_adder_check_tb is
    signal a, b, s : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal cin, cout : STD_LOGIC := '0';

    type vec_t is record
        a, b : STD_LOGIC_VECTOR(3 downto 0);
        cout : STD_LOGIC;
        s    : STD_LOGIC_VECTOR(3 downto 0);
    end record;
    type vec_arr_t is array (natural range <>) of vec_t;

    -- The ten cases recorded in the lab results table (Cin = 0).
    constant RECORDED : vec_arr_t := (
        ("0000", "0001", '0', "0001"),   --  0 +  1 =  1
        ("0010", "0010", '0', "0100"),   --  2 +  2 =  4
        ("0011", "0101", '0', "1000"),   --  3 +  5 =  8
        ("0110", "0111", '0', "1101"),   --  6 +  7 = 13
        ("0111", "0011", '0', "1010"),   --  7 +  3 = 10
        ("1010", "0001", '0', "1011"),   -- 10 +  1 = 11
        ("1001", "0110", '0', "1111"),   --  9 +  6 = 15
        ("1100", "1100", '1', "1000"),   -- 12 + 12 = 24
        ("1011", "0011", '0', "1110"),   -- 11 +  3 = 14
        ("1111", "1111", '1', "1110")    -- 15 + 15 = 30
    );
begin
    uut: entity work.ripple_adder port map (A => a, B => b, Cin => cin, S => s, Cout => cout);

    check: process
        variable expected : unsigned(4 downto 0);
    begin
        -- Phase 1: the recorded lab vectors.
        cin <= '0';
        for i in RECORDED'range loop
            a <= RECORDED(i).a;
            b <= RECORDED(i).b;
            wait for 10 ns;
            assert s = RECORDED(i).s and cout = RECORDED(i).cout
                report "Recorded vector " & integer'image(i) & " mismatch"
                severity failure;
        end loop;
        report "ripple_adder: all 10 recorded lab vectors verified." severity note;

        -- Phase 2: exhaustive sweep of all 512 combinations.
        for ai in 0 to 15 loop
            for bi in 0 to 15 loop
                for ci in 0 to 1 loop
                    a <= STD_LOGIC_VECTOR(to_unsigned(ai, 4));
                    b <= STD_LOGIC_VECTOR(to_unsigned(bi, 4));
                    cin <= '1' when ci = 1 else '0';
                    wait for 10 ns;
                    expected := to_unsigned(ai + bi + ci, 5);
                    assert unsigned(cout & s) = expected
                        report "Exhaustive mismatch: " & integer'image(ai) & " + " &
                               integer'image(bi) & " + " & integer'image(ci)
                        severity failure;
                end loop;
            end loop;
        end loop;
        report "ripple_adder: exhaustive 512-case sweep verified." severity note;
        wait;
    end process;
end test;
