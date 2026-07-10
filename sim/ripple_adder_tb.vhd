-- Original Vivado behavioral-simulation stimulus (0 ns .. 1000 ns).
-- Drives the ten input vectors recorded in the lab results table; outputs are
-- inspected on the waveform. See ripple_adder_check_tb.vhd for the
-- self-checking version of the same vectors.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ripple_adder_tb is
end ripple_adder_tb;

architecture Behavioral of ripple_adder_tb is
    component ripple_adder
        Port (
            A    : in  STD_LOGIC_VECTOR (3 downto 0);
            B    : in  STD_LOGIC_VECTOR (3 downto 0);
            Cin  : in  STD_LOGIC;
            S    : out STD_LOGIC_VECTOR (3 downto 0);
            Cout : out STD_LOGIC
        );
    end component;

    signal sA    : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal sB    : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal sCin  : STD_LOGIC := '0';
    signal sS    : STD_LOGIC_VECTOR (3 downto 0);
    signal sCout : STD_LOGIC;
begin
    uut: ripple_adder port map (
        A => sA,
        B => sB,
        Cin => sCin,
        S => sS,
        Cout => sCout
    );

    stimulus: process
    begin
        sCin <= '0';

        sA <= "0000"; sB <= "0001"; wait for 100 ns;
        sA <= "0010"; sB <= "0010"; wait for 100 ns;
        sA <= "0011"; sB <= "0101"; wait for 100 ns;
        sA <= "0110"; sB <= "0111"; wait for 100 ns;
        sA <= "0111"; sB <= "0011"; wait for 100 ns;
        sA <= "1010"; sB <= "0001"; wait for 100 ns;
        sA <= "1001"; sB <= "0110"; wait for 100 ns;
        sA <= "1100"; sB <= "1100"; wait for 100 ns;
        sA <= "1011"; sB <= "0011"; wait for 100 ns;
        sA <= "1111"; sB <= "1111"; wait;
    end process;
end Behavioral;
