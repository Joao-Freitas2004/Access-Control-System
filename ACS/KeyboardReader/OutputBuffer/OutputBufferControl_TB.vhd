library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity OutputBufferControl_TB is
end entity;

architecture behavioral of OutputBufferControl_TB is
    component OutputBufferControl is
        port (
            clk    : in std_logic;
            reset  : in std_logic;
            load   : in std_logic;
            ack    : in std_logic;
            wReg   : out std_logic;
            obFree : out std_logic;
            dVal   : out std_logic
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sCLK, sRESET, sLoad, sAck, sWReg, sObFree, sDVal : std_logic;
begin
    UUT : OutputBufferControl port map(sCLK, sRESET, sLoad, sAck, sWReg, sObFree, sDVal);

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
        sLoad  <= '0';
        sAck   <= '0';
        wait for MCLK_PERIOD;
        sRESET <= '0';
        wait for MCLK_PERIOD;

        -- wReg = '1' and obFree = '0' and dVal = '0'
        sLoad <= '1';
        wait for MCLK_PERIOD;

        -- wReg = '0' and obFree = '0' and dVal = '1'
        sLoad <= '0';
        wait for MCLK_PERIOD;

        -- wReg = '0' and obFree = '0' and dVal = '0'
        sAck <= '1';
        wait for MCLK_PERIOD;

        -- wReg = '0' and obFree = '1' and dVal = '0'
        sAck <= '0';
        wait for MCLK_PERIOD;

        wait;
    end process;
end;
