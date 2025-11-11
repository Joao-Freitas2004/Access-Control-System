library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity KeyControl_Top_TB is
end;

architecture behavioral of KeyControl_Top_TB is
    component KeyControl_Top is
        port (
            RESET  : in std_logic;
            clk    : in std_logic;
            KPress : in std_logic;
            KAck   : in std_logic;
            Kval   : out std_logic;
            KScan  : out std_logic
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sRESET, sCLK, sKPress, sKAck, sKval, sKScan : std_logic;
begin
    UUT : KeyControl_Top port map(sRESET, sCLK, sKPress, sKAck, sKval, sKScan);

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

        -- key pressed
        sKPress <= '1';
        sKack   <= '0';
        wait for MCLK_PERIOD;
        -- (sKval should be 1, sKScan should be 0)

        -- key released
        sKPress <= '0';
        wait for MCLK_PERIOD;
        -- nothing should change (sKval should be 1, sKScan should be 0)

        -- key acknowledged
        sKack <= '1';
        wait for MCLK_PERIOD;
        -- (sKval should be 0, sKScan should be 0)

        -- wait for kack to be released
        sKack <= '0';
        wait for MCLK_PERIOD;
        -- (sKval should be 0, sKScan should be 1)        

        wait;
    end process;
end;
