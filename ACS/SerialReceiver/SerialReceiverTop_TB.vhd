library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity SerialReceiverTop_TB is
end;

architecture behavioral of SerialReceiverTop_TB is
    component SerialReceiverTop
        port (
            reset  : in std_logic;
            SDX    : in std_logic;
            clk    : in std_logic;
            sclk   : in std_logic;
            nSS    : in std_logic;
            accept : in std_logic;
            busy   : out std_logic;
            Data   : out std_logic_vector(4 downto 0);
            DXVal  : out std_logic
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    constant SCLK_PERIOD      : time := 1 ms;
    constant SCLK_HALF_PERIOD : time := SCLK_PERIOD/2;

    -- sCLK -> clock
    -- sSCLK -> software clock
    signal sRESET, sSDX, sCLK, sSCLK, snSS, sAccept, sBusy, sDXVal : std_logic;
    signal sData                                                   : std_logic_vector(4 downto 0);

    procedure tick_sSCLK(signal clk : inout std_logic) is
    begin
        clk <= '1';
        wait for SCLK_HALF_PERIOD;
        clk <= '0';
        wait for SCLK_HALF_PERIOD;
    end procedure;
begin
    UUT : SerialReceiverTop port map(sRESET, sSDX, sCLK, sSCLK, snSS, sAccept, sBusy, sData, sDXVal);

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

        sAccept <= '0';
        snSS    <= '0';
        wait for MCLK_PERIOD;

        -- write (from MSB to LSB)
        sSDX <= '1';
        tick_sSCLK(sSCLK);

        sSDX <= '1';
        tick_sSCLK(sSCLK);

        sSDX <= '0';
        tick_sSCLK(sSCLK);

        sSDX <= '0';
        tick_sSCLK(sSCLK);

        sSDX <= '1';
        tick_sSCLK(sSCLK);
        -- end write

        snSS <= '1';
        wait for MCLK_PERIOD;

        wait;
    end process;
end;
