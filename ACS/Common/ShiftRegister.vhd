library ieee;
use ieee.std_logic_1164.all;

entity ShiftRegister is
    port (
        reset  : in std_logic;
        data   : in std_logic;
        clk    : in std_logic;
        enable : in std_logic;
        q      : out std_logic_vector(4 downto 0)
    );
end entity;

architecture arq_ShiftRegister of ShiftRegister is
    component FFD is
        port (
            CLK   : in std_logic;
            RESET : in std_logic;
            SET   : in std_logic;
            D     : in std_logic;
            EN    : in std_logic;
            Q     : out std_logic
        );
    end component;

    signal D0, D1, D2, D3 : std_logic;
begin
    ff0 : FFD port map(clk, reset, '0', data, enable, D3);
    ff1 : FFD port map(clk, reset, '0', D3, enable, D2);
    ff2 : FFD port map(clk, reset, '0', D2, enable, D1);
    ff3 : FFD port map(clk, reset, '0', D1, enable, D0);
    ff4 : FFD port map(clk, reset, '0', D0, enable, q(0));

    q(4) <= D3;
    q(3) <= D2;
    q(2) <= D1;
    q(1) <= D0;
end;
