library ieee;
use ieee.std_logic_1164.all;

entity Mux4x2_TB is
end entity;

architecture behavioral of Mux4x2_TB is
    component Mux4x2 is
        port (
            S1, S0, X3, X2, X1, X0 : in std_logic;
            Y                      : out std_logic
        );
    end component;

    signal sS1, sS0, sX3, sX2, sX1, sX0, sY : std_logic;
begin
    UUT : Mux4x2 port map(sS1, sS0, sX3, sX2, sX1, sX0, sY);

    stimulus : process
    begin
        -- Y = 1
        sS1 <= '0';
        sS0 <= '0';
        sX3 <= '0';
        sX2 <= '1';
        sX1 <= '0';
        sX0 <= '1';
        wait for 20 ns;

        -- Y = 0
        sS1 <= '0';
        sS0 <= '1';
        sX3 <= '0';
        sX2 <= '1';
        sX1 <= '0';
        sX0 <= '1';
        wait for 20 ns;

        -- Y = 1
        sS1 <= '1';
        sS0 <= '0';
        sX3 <= '0';
        sX2 <= '1';
        sX1 <= '0';
        sX0 <= '1';
        wait for 20 ns;

        -- Y = 0
        sS1 <= '1';
        sS0 <= '1';
        sX3 <= '0';
        sX2 <= '1';
        sX1 <= '0';
        sX0 <= '1';
        wait for 20 ns;

        wait;
    end process;
end;
