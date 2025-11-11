library ieee;
use ieee.std_logic_1164.all;

entity RBC_TB is
end entity;

architecture behavioral of RBC_TB is
    component RBC is
        port (
            clk    : in std_logic;
            reset  : in std_logic;
            dav    : in std_logic;
            cts    : in std_logic;
            full   : in std_logic;
            empty  : in std_logic;
            wrRam  : out std_logic;
            selPut : out std_logic;
            incPut : out std_logic;
            incGet : out std_logic;
            wrReg  : out std_logic;
            dac    : out std_logic
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sClk, sReset, sDav, sCts, sFull, sEmpty, sWrRam, sSelPut, sIncPut, sIncGet, sWrReg, sDac : std_logic;
begin
    UUT : RBC port map(sClk, sReset, sDav, sCts, sFull, sEmpty, sWrRam, sSelPut, sIncPut, sIncGet, sWrReg, sDac);

    clk_gen : process
    begin
        sCLK <= '0';
        wait for MCLK_HALF_PERIOD;
        sCLK <= '1';
        wait for MCLK_HALF_PERIOD;
    end process;

    stimulus : process
    begin
        sReset <= '1';
        sDav   <= '0';
        sCts   <= '0';
        sFull  <= '0';
        sEmpty <= '1';
        wait for MCLK_PERIOD;
        sReset <= '0';
        wait for MCLK_PERIOD;

        -- Transition from IDLE to GETTING
        sCts   <= '1';
        sEmpty <= '0';
        wait for MCLK_PERIOD;

        -- Transition from GETTING to INC_GET
        sCts <= '0';
        wait for MCLK_PERIOD;

        -- Transition from INC_GET to IDLE
        wait for MCLK_PERIOD;

        -- Transition from IDLE to SEL_PUT
        sDav  <= '1';
        sFull <= '0';
        wait for MCLK_PERIOD;

        -- Transition from SEL_PUT to PUTTING
        wait for MCLK_PERIOD;

        -- Transition from PUTTING to INC_PUT
        wait for MCLK_PERIOD;

        -- Transition from INC_PUT to WAITING
        wait for MCLK_PERIOD;

        -- Transition from WAITING to IDLE
        sDav <= '0';
        wait for MCLK_PERIOD;

        wait;
    end process;
end architecture;
