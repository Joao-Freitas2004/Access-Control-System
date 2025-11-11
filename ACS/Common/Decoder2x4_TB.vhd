library ieee;
use ieee.std_logic_1164.all;

entity Decoder2x4_TB is
end;

architecture behavioral of Decoder2x4_TB is
    component Decoder2x4 is
        port (
            S1, S0     : in std_logic;
            O0, O1, O2 : out std_logic
        );
    end component;

    signal sS1, sS0, sO0, sO1, sO2 : std_logic;
begin
    UUT : Decoder2x4 port map(sS1, sS0, sO0, sO1, sO2);

    stimulus : process
    begin
        -- O2 = '0' and O1 = '0' and O0 = '0'
        sS0 <= '1';
        sS1 <= '1';
        wait for 20 ns;

        -- O2 = '1' and O1 = '0' and O0 = '0'
        sS0 <= '0';
        wait for 20 ns;

        -- O2 = '0' and O1 = '1' and O0 = '0'
        sS0 <= '1';
        sS1 <= '0';
        wait for 20 ns;

        -- O2 = '0' and O1 = '0' and O0 = '1'
        sS0 <= '0';
        wait;
    end process;
end;
