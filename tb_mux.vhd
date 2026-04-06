library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_MUX is
end TB_MUX;

architecture Behavioral of TB_MUX is

    component MUX_2_1
        Port (
            A, B : in STD_LOGIC;
            SEL  : in STD_LOGIC;
            Y    : out STD_LOGIC
        );
    end component;

    signal A, B, SEL, Y : STD_LOGIC;

begin

    uut: MUX_2_1 port map (
        A => A,
        B => B,
        SEL => SEL,
        Y => Y
    );

    process
    begin
        -- Caso 1
        A <= '0'; B <= '1'; SEL <= '0';
        wait for 10 ns;

        assert (Y = '0') report "Error caso 1" severity error;

        -- Caso 2
        A <= '0'; B <= '1'; SEL <= '1';
        wait for 10 ns;

        assert (Y = '1') report "Error caso 2" severity error;

        -- Caso 3
        A <= '1'; B <= '0'; SEL <= '0';
        wait for 10 ns;

        assert (Y = '1') report "Error caso 3" severity error;

        -- Caso 4
        A <= '1'; B <= '0'; SEL <= '1';
        wait for 10 ns;

        assert (Y = '0') report "Error caso 4" severity error;

        wait;
    end process;

end Behavioral;
