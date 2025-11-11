library ieee;
use ieee.std_logic_1164.all;

entity ShiftRegister_TB is
end entity;

architecture behavioral of ShiftRegister_TB is
    component ShiftRegister is
        port (
            reset  : in std_logic;
            data   : in std_logic;
            clk    : in std_logic;
            enable : in std_logic;
            q      : out std_logic_vector(4 downto 0)
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sRESET, sData, sCLK, sEnable : std_logic;
    signal sQ                           : std_logic_vector(4 downto 0);
begin
    UUT : ShiftRegister port map(sRESET, sData, sCLK, sEnable, sQ);

    clk_gen : process
    begin
        sCLK <= '0';
        wait for MCLK_HALF_PERIOD;
        sCLK <= '1';
        wait for MCLK_HALF_PERIOD;
    end process;

    stimulus : process
    begin
        sRESET  <= '1';
        sData   <= '0';
        sEnable <= '0';
        wait for MCLK_PERIOD;
        sRESET <= '0';
        wait for MCLK_PERIOD;

        -- Data: 10110
        sData   <= '0';
        sEnable <= '0';
        wait for MCLK_PERIOD;
        sEnable <= '1';
        wait for MCLK_PERIOD;
        sData <= '1';
        wait for MCLK_PERIOD;
        wait for MCLK_PERIOD;
        sData <= '0';
        wait for MCLK_PERIOD;
        sData <= '1';
        wait for MCLK_PERIOD;
        sEnable <= '0';
        wait;
    end process;
end;
