library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity SDC_Top_TB is
end entity;

architecture behavioral of SDC_Top_TB is
    component SDC_Top
        port (
            reset   : in std_logic;
            clk     : in std_logic;
            sclk    : in std_logic; -- software clock
            nSS     : in std_logic;
            SDX     : in std_logic;
            sClose  : in std_logic;
            sOpen   : in std_logic;
            pSensor : in std_logic;
            busy    : out std_logic;
            onOff   : out std_logic;
            dout    : out std_logic_vector(4 downto 0)
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    constant SCLK_PERIOD      : time := 1 ms;
    constant SCLK_HALF_PERIOD : time := SCLK_PERIOD/2;

    -- Normal clock (sCLK) process
    signal sRESET, sCLK, sSCLK, snSS, sSDX, sSClose, sSOpen, sPSensor, sBusy, sOnOff : std_logic;
    signal sDout                                                                     : std_logic_vector(4 downto 0);

    procedure tick_sSCLK(signal clk : inout std_logic) is
    begin
        clk <= '1';
        wait for SCLK_HALF_PERIOD;
        clk <= '0';
        wait for SCLK_HALF_PERIOD;
    end procedure;

begin
    UUT : SDC_Top port map(sRESET, sCLK, sSCLK, snSS, sSDX, sSClose, sSOpen, sPSensor, sBusy, sOnOff, sDout);

    clk_gen : process
    begin
        sCLK <= '0';
        wait for MCLK_HALF_PERIOD;
        sCLK <= '1';
        wait for MCLK_HALF_PERIOD;
    end process;

    stimulus : process
    begin
        sRESET <= '1';
        tick_sSCLK(sSCLK);
        sRESET <= '0';

        snSS     <= '1';
        sSClose  <= '0';
        sSOpen   <= '0';
        sPSensor <= '0';
        wait for MCLK_PERIOD;

        snSS     <= '0';
        sSClose  <= '1';
        sSOpen   <= '0';
        sPSensor <= '1';
        wait for MCLK_PERIOD;

        sSDX <= '1';
        tick_sSCLK(sSCLK);

        sSDX <= '0';
        tick_sSCLK(sSCLK);

        -- Write test data
        sSDX <= '1';
        tick_sSCLK(sSCLK);

        sSDX <= '0';
        tick_sSCLK(sSCLK);

        sSDX <= '1';
        tick_sSCLK(sSCLK);

        sSDX <= '0';
        tick_sSCLK(sSCLK);

        sSDX <= '1';
        tick_sSCLK(sSCLK);

        sSDX <= '0';
        tick_sSCLK(sSCLK);

        sSDX <= '1';
        tick_sSCLK(sSCLK);

        snSS <= '1';
        wait for MCLK_PERIOD;

        wait;
    end process;
end architecture;
