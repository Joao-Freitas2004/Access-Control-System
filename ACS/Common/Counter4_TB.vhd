library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity Counter4_TB is
end;

architecture behavioral of Counter4_TB is
    component Counter4 is
        port (
            CLK : in std_logic;
            CE  : in std_logic;
            RES : in std_logic;
            CNT : out std_logic_vector(3 downto 0)
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sCLK, sCE, sRES : std_logic;
    signal sCount          : std_logic_vector(3 downto 0);
begin
    UUT : Counter4 port map(sCLK, sCE, sRES, sCount);

    clk_gen : process
    begin
        sCLK <= '0';
        wait for MCLK_HALF_PERIOD;
        sCLK <= '1';
        wait for MCLK_HALF_PERIOD;
    end process;

    stimulus : process
    begin
        sRES <= '1';
        wait for MCLK_PERIOD;
        sRES <= '0';
        sCE  <= '1';

        wait for MCLK_PERIOD * 8;

        sRES <= '1';
        wait for MCLK_PERIOD;
        sRES <= '0';

        wait for MCLK_PERIOD * 16;

        sRES <= '1';
        wait for MCLK_PERIOD;
        sRES <= '0';
        sCE  <= '0';

        -- Case where it does not count
        wait for MCLK_PERIOD * 8;
        wait;
    end process;
end;
