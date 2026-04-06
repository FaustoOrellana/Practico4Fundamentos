library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MUX_2_1 is
    Port (
        A, B : in STD_LOGIC;
        SEL  : in STD_LOGIC;
        Y    : out STD_LOGIC
    );
end MUX_2_1;

architecture Behavioral of MUX_2_1 is
begin
    Y <= A when SEL = '0' else B;
end Behavioral;
