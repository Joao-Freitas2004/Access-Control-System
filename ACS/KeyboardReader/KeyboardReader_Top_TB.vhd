library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity KeyboardReader_Top_TB is
end;

architecture behavioral of KeyboardReader_Top_TB is
    component KeyboardReader_Top is
        port (
            clk   : in std_logic;
            RESET : in std_logic;
            ROW   : in std_logic_vector(3 downto 0);
            KAck  : in std_logic;
            Dval  : out std_logic;
            COL   : out std_logic_vector(2 downto 0);
            K     : out std_logic_vector(3 downto 0)
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sCLK, sRESET, sKAck, sDval : std_logic;
    signal sROW, sK                   : std_logic_vector(3 downto 0);
    signal sCOL                       : std_logic_vector(2 downto 0);
begin
    UUT : KeyboardReader_Top port map(sCLK, sRESET, sROW, sKAck, sDval, sCOL, sK);

    clk_gen : process
    begin
        sCLK <= '0';
        wait for MCLK_HALF_PERIOD;
        sCLK <= '1';
        wait for MCLK_HALF_PERIOD;
    end process;

    stimulus : process
    begin
        -- README: clock div should be disabled to run this TB

        sRESET <= '1';
        sKAck  <= '0';
        sROW   <= "1111";
        wait for MCLK_PERIOD;
        sRESET <= '0';

        -- write 12 keys

        sROW <= "0001";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;
        sROW <= "0001";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;
        sROW <= "0001";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;

        -- unused column
        wait for MCLK_PERIOD * 10;

        sROW <= "0010";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;
        sROW <= "0010";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;
        sROW <= "0010";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;

        -- unused column
        wait for MCLK_PERIOD * 10;

        sROW <= "0100";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;
        sROW <= "0100";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;
        sROW <= "0100";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;

        -- unused column
        wait for MCLK_PERIOD * 10;

        sROW <= "1000";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;
        sROW <= "1000";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;
        sROW <= "1000";
        wait for MCLK_PERIOD * 10;
        sROW <= "1111";
        wait for MCLK_PERIOD * 10;

        -- read keys
        sKAck <= '1';
        wait for MCLK_PERIOD * 10;
        sKAck <= '0';
        wait for MCLK_PERIOD * 10;
        sKAck <= '1';
        wait for MCLK_PERIOD * 10;
        sKAck <= '0';
        wait for MCLK_PERIOD * 10;
        sKAck <= '1';
        wait for MCLK_PERIOD * 10;
        sKAck <= '0';
        wait for MCLK_PERIOD * 10;
        sKAck <= '1';
        wait for MCLK_PERIOD * 10;
        sKAck <= '0';
        wait for MCLK_PERIOD * 10;
        sKAck <= '1';
        wait for MCLK_PERIOD * 10;
        sKAck <= '0';
        wait for MCLK_PERIOD * 10;
        sKAck <= '1';
        wait for MCLK_PERIOD * 10;
        sKAck <= '0';
        wait for MCLK_PERIOD * 10;
        sKAck <= '1';
        wait for MCLK_PERIOD * 10;
        sKAck <= '0';
        wait for MCLK_PERIOD * 10;
        sKAck <= '1';
        wait for MCLK_PERIOD * 10;
        sKAck <= '0';
        wait for MCLK_PERIOD * 10;
        sKAck <= '1';
        wait for MCLK_PERIOD * 10;
        sKAck <= '0';
        wait for MCLK_PERIOD * 10;
        sKAck <= '1';
        wait for MCLK_PERIOD * 10;
        sKAck <= '0';
        wait for MCLK_PERIOD * 10;

        wait;
    end process;
end;
