library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity RingBuffer_Top_TB is
end;

architecture behavioral of RingBuffer_Top_TB is
    component RingBuffer_Top is
        port (
            clk   : in std_logic;
            reset : in std_logic;
            din   : in std_logic_vector(3 downto 0);
            dav   : in std_logic;
            cts   : in std_logic;
            dout  : out std_logic_vector(3 downto 0);
            wReg  : out std_logic;
            dac   : out std_logic
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sCLK, sRESET, sDav, sCts, sWReg, sDac : std_logic;
    signal sDin, sDout                           : std_logic_vector(3 downto 0);
begin
    UUT : RingBuffer_Top port map(sCLK, sRESET, sDin, sDav, sCts, sDout, sWReg, sDac);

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
        sDin   <= "0000";
        sDav   <= '0';
        sCts   <= '0';
        wait for MCLK_PERIOD;
        sRESET <= '0';

        -- write 0000
        sDin <= "0000";
        sDav <= '1';
        wait for MCLK_PERIOD * 4;
        -- sDac should be 1
        sDav <= '0';
        wait for MCLK_PERIOD;

        -- write 0001
        sDin <= "0001";
        sDav <= '1';
        wait for MCLK_PERIOD * 4;
        -- sDac should be 1
        sDav <= '0';
        wait for MCLK_PERIOD;

        -- write 0010
        sDin <= "0010";
        sDav <= '1';
        wait for MCLK_PERIOD * 4;
        -- sDac should be 1
        sDav <= '0';
        wait for MCLK_PERIOD;

        -- write 0011
        sDin <= "0011";
        sDav <= '1';
        wait for MCLK_PERIOD * 4;
        -- sDac should be 1
        sDav <= '0';
        wait for MCLK_PERIOD;

        -- write 0100
        sDin <= "0100";
        sDav <= '1';
        wait for MCLK_PERIOD * 4;
        -- sDac should be 1
        sDav <= '0';
        wait for MCLK_PERIOD;

        -- write 0101
        sDin <= "0101";
        sDav <= '1';
        wait for MCLK_PERIOD * 4;
        -- sDac should be 1
        sDav <= '0';
        wait for MCLK_PERIOD;

        -- write 0110
        sDin <= "0110";
        sDav <= '1';
        wait for MCLK_PERIOD * 4;
        -- sDac should be 1
        sDav <= '0';
        wait for MCLK_PERIOD;

        -- write 0111
        sDin <= "0111";
        sDav <= '1';
        wait for MCLK_PERIOD * 4;
        -- sDac should be 1
        sDav <= '0';
        wait for MCLK_PERIOD;

        -- write 1000
        sDin <= "1000";
        sDav <= '1';
        wait for MCLK_PERIOD * 4;
        -- sDac should be 0
        sDav <= '0';
        wait for MCLK_PERIOD;

        -- READ

        sCts <= '1';
        wait for MCLK_PERIOD;
        sCts <= '0';
        wait for MCLK_PERIOD;
        -- sDout should be 0000

        sCts <= '1';
        wait for MCLK_PERIOD;
        sCts <= '0';
        wait for MCLK_PERIOD * 2;
        -- sDout should be 0001

        sCts <= '1';
        wait for MCLK_PERIOD;
        sCts <= '0';
        wait for MCLK_PERIOD * 2;
        -- sDout should be 0010

        sCts <= '1';
        wait for MCLK_PERIOD;
        sCts <= '0';
        wait for MCLK_PERIOD * 2;
        -- sDout should be 0011

        sCts <= '1';
        wait for MCLK_PERIOD;
        sCts <= '0';
        wait for MCLK_PERIOD * 2;
        -- sDout should be 0100

        sCts <= '1';
        wait for MCLK_PERIOD;
        sCts <= '0';
        wait for MCLK_PERIOD * 2;
        -- sDout should be 0101

        sCts <= '1';
        wait for MCLK_PERIOD;
        sCts <= '0';
        wait for MCLK_PERIOD * 2;
        -- sDout should be 0110

        sCts <= '1';
        wait for MCLK_PERIOD;
        sCts <= '0';
        wait for MCLK_PERIOD * 2;
        -- sDout should be 0111

        wait;
    end process;
end;
