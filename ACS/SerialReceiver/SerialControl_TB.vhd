library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity SerialControl_TB is
end;

architecture behavioral of SerialControl_TB is
    component SerialControl is
        port (
            reset  : in std_logic;
            clk    : in std_logic;
            enRX   : in std_logic;
            accept : in std_logic;
            eq5    : in std_logic;
            busy   : out std_logic;
            DXVal  : out std_logic;
            wr     : out std_logic;
            clr    : out std_logic
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sRESET, sCLK, sEnRX, sAccept, sEq5, sBusy, sDXVal, sWr, sClr : std_logic;
begin
    UUT : SerialControl port map(sRESET, sCLK, sEnRX, sAccept, sEq5, sBusy, sDXVal, sWr, sClr);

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
        wait for MCLK_PERIOD;
        sRESET <= '0';

        -- clear should be '1'

        sEnRX <= '1';
        wait for MCLK_PERIOD;
        -- wr should be '1'

        sEnRX <= '0';
        wait for MCLK_PERIOD;
        -- wr should be '0'

        sEq5 <= '1';
        wait for MCLK_PERIOD;
        -- dxVal should be '1'
        -- busy should be '1'

        sAccept <= '1';
        wait for MCLK_PERIOD;

        sAccept <= '0';
        wait for MCLK_PERIOD;
        -- clear should be '1'

        wait;
    end process;
end;
