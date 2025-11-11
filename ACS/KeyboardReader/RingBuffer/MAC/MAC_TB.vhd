library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity MAC_TB is
end;

architecture behavioral of MAC_TB is
    component MAC is
        port (
            clk    : in std_logic;
            reset  : in std_logic;
            put    : in std_logic;
            incPut : in std_logic;
            incGet : in std_logic;
            full   : out std_logic;
            empty  : out std_logic;
            addr   : out std_logic_vector(2 downto 0)
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sCLK, sRESET, sPut, sIncPut, sIncGet, sFull, sEmpty : std_logic;
    signal sAddr                                               : std_logic_vector(2 downto 0);
begin
    UUT : MAC port map(sCLK, sRESET, sPut, sIncPut, sIncGet, sFull, sEmpty, sAddr);

    clk_gen : process
    begin
        sCLK <= '0';
        wait for MCLK_HALF_PERIOD;
        sCLK <= '1';
        wait for MCLK_HALF_PERIOD;
    end process;

    stimulus : process
    begin
        sPut    <= '0';
        sIncPut <= '0';
        sIncGet <= '0';

        sRESET <= '1';
        wait for MCLK_PERIOD;
        sRESET <= '0';

        -- empty should be 1
        -- full should be 0

        -- simulate 4 + 4 puts
        sPut    <= '1';
        sIncPut <= '1';
        wait for MCLK_PERIOD * 4;
        -- addr (put) should be 4
        wait for MCLK_PERIOD * 4;
        -- addr (put) should be 0
        -- full should be 1
        sIncPut <= '0';

        -- simulate 4 + 4 gets
        sPut    <= '0';
        sIncGet <= '1';
        wait for MCLK_PERIOD * 4;
        -- addr (get) should be 4
        wait for MCLK_PERIOD * 4;
        -- addr (get) should be 0
        -- empty should be 1
        sIncGet <= '0';

        wait;
    end process;
end;
