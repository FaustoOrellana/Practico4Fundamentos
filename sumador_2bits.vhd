library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity SUMADOR_2BITS is
    Port (
        A, B : in STD_LOGIC_VECTOR (1 downto 0);
        S    : out STD_LOGIC_VECTOR (2 downto 0)
    );
end SUMADOR_2BITS;

architecture Behavioral of SUMADOR_2BITS is
begin
    S <= std_logic_vector(unsigned(A) + unsigned(B));
end Behavioral;
