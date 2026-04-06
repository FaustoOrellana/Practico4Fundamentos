library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity COMPARADOR is
    Port (
        A, B : in STD_LOGIC;
        IGUAL : out STD_LOGIC
    );
end COMPARADOR;

architecture Behavioral of COMPARADOR is
begin
    IGUAL <= '1' when A = B else '0';
end Behavioral;
