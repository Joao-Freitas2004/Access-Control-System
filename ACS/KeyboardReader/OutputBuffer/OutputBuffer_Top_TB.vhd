library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity OutputBuffer_Top_TB is
end entity;

architecture behavioral of OutputBuffer_Top_TB is
    component OutputBuffer_Top is
        port (
            clk    : in std_logic;
            reset  : in std_logic;
            din    : in std_logic_vector(3 downto 0);
            load   : in std_logic;
            ack    : in std_logic;
            dout   : out std_logic_vector(3 downto 0);
            obFree : out std_logic;
            dVal   : out std_logic
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sCLK, sRESET, sLoad, sAck, sObFree, sDVal : std_logic;
    signal sDin, sDout                               : std_logic_vector(3 downto 0);
begin
    UUT : OutputBuffer_Top port map(sCLK, sRESET, sDin, sLoad, sAck, sDout, sObFree, sDVal);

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
        sDin   <= "0101";
        sLoad  <= '0';
        sAck   <= '0';
        wait for MCLK_PERIOD;

        -- Dout = "0000" ObFree = '1' Dval = '0'
        sReset <= '0';
        sLoad  <= '1';
        wait for MCLK_PERIOD;

        -- ObFree = '0' Dout = "0101" Dval = '0'
        sAck <= '1';
        wait for MCLK_PERIOD;

        sAck <= '0';
        wait for MCLK_PERIOD;

        -- New data in but loadless
        sDin  <= "1111";
        sLoad <= '0';
        wait for MCLK_PERIOD;

        -- Reset 
        sLoad  <= '1';
        sReset <= '1';
        wait for MCLK_PERIOD;

        wait;
    end process;
end;
