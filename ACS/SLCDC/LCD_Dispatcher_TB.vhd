library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity LCD_Dispatcher_TB is
end entity;

architecture behavioral of LCD_Dispatcher_TB is
    component LCD_Dispatcher is
        port (
            reset : in std_logic;
            clk   : in std_logic;
            dval  : in std_logic;
            din   : in std_logic_vector(4 downto 0);
            wrl   : out std_logic;
            dout  : out std_logic_vector(4 downto 0);
            done  : out std_logic
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sReset : std_logic;
    signal sClk   : std_logic;
    signal sDval  : std_logic;
    signal sDin   : std_logic_vector(4 downto 0);
    signal sWrl   : std_logic;
    signal sDout  : std_logic_vector(4 downto 0);
    signal sDone  : std_logic;
begin
    UUT : LCD_Dispatcher port map(sReset, sClk, sDval, sDin, sWrl, sDout, sDone);

    clk_gen : process
    begin
        sClk <= '0';
        wait for MCLK_HALF_PERIOD;
        sClk <= '1';
        wait for MCLK_HALF_PERIOD;
    end process;

    stimulus : process
    begin
        sReset <= '1';
        wait for MCLK_PERIOD * 1;
        sReset <= '0';

        -- shouldn't write
        sDval <= '0';
        sDin  <= "01010";
        wait for MCLK_PERIOD * 12;

        -- should write
        sDval <= '1';
        sDin  <= "10101";
        wait for MCLK_PERIOD * 12;

        sDval <= '0';

        wait;
    end process;
end;
