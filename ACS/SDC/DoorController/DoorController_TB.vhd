library ieee;
use ieee.std_logic_1164.all;

entity DoorController_TB is
end;

architecture behavioral of DoorController_TB is
    component DoorController is
        port (
            clk     : in std_logic;
            RESET   : in std_logic;
            Dval    : in std_logic;
            Din     : in std_logic_vector(4 downto 0);
            Sclose  : in std_logic;
            Sopen   : in std_logic;
            Psensor : in std_logic;
            OnOff   : out std_logic;
            Dout    : out std_logic_vector(4 downto 0);
            done    : out std_logic
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    constant SCLK_PERIOD      : time := 1 ms;
    constant SCLK_HALF_PERIOD : time := SCLK_PERIOD/2;

    signal sClk, sRESET, sDval, sSclose, sSopen, sPsensor, sOnOff, sDone : std_logic;
    signal sDin, sDout                                                   : std_logic_vector(4 downto 0);

begin
    UUT : DoorController port map(sClk, sRESET, sDval, sDin, sSclose, sSopen, sPsensor, sOnOff, sDout, sDone);

    clk_gen : process
    begin
        sClk <= '0';
        wait for MCLK_HALF_PERIOD;
        sClk <= '1';
        wait for MCLK_HALF_PERIOD;
    end process;

    stimulus : process
    begin
        sSclose  <= '0';
        sSopen   <= '1';
        sPsensor <= '0';
        sDval    <= '0';
        sRESET   <= '1';
        wait for MCLK_PERIOD;
        sRESET <= '0';

        -- close
        sDin  <= "01110";
        sDval <= '1';
        wait for MCLK_PERIOD;

        -- presence detected (open)
        sPsensor <= '1';
        wait for MCLK_PERIOD;

        -- completely open (stop openning)
        sSopen <= '1';
        wait for MCLK_PERIOD;

        -- sensor is clear (close)
        sPsensor <= '0';
        wait for MCLK_PERIOD;

        -- completely closed (stop closing)
        sSclose <= '1';
        wait for MCLK_PERIOD;

        -- return to idle
        sDval <= '0';
        wait for MCLK_PERIOD;

        wait;
    end process;
end;
