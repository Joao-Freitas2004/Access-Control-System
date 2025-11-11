library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity SLCDC_Top_TB is
end;

architecture behavioral of SLCDC_Top_TB is
    component SLCDC_Top is
        port (
            reset : in std_logic;
            nSS   : in std_logic;
            clk   : in std_logic;
            sCLK  : in std_logic; -- software clock
            SDX   : in std_logic;
            wrl   : out std_logic;
            dout  : out std_logic_vector(4 downto 0)
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    constant SCLK_PERIOD      : time := 1 ms;
    constant SCLK_HALF_PERIOD : time := SCLK_PERIOD/2;

    -- sCLK -> clock
    -- sSCLK -> software clock
    signal sReset, sCLK, sSCLK, sSDX, snSS, swrl : std_logic;
    signal sDout                                 : std_logic_vector(4 downto 0);

    procedure tick_sSCLK(signal clk : inout std_logic) is
    begin
        clk <= '1';
        wait for SCLK_HALF_PERIOD;
        clk <= '0';
        wait for SCLK_HALF_PERIOD;
    end procedure;
begin
    UUT : SLCDC_Top port map(sReset, snSS, sCLK, ssCLK, sSDX, swrl, sdout);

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
        tick_sSCLK(sSCLK);
        sReset <= '0';

        snSS <= '0';
        wait for MCLK_PERIOD;

        -- write 10011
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

        -- wait for dispatcher

        wait for MCLK_PERIOD * 16;

        wait;
    end process;
end;
