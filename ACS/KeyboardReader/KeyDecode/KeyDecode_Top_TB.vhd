library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity KeyDecode_Top_TB is
end entity;

architecture behavioral of KeyDecode_Top_TB is
    component KeyDecode_Top is
        port (
            clk   : in std_logic;
            RESET : in std_logic;
            ROW   : in std_logic_vector(3 downto 0);
            KAck  : in std_logic;
            Kval  : out std_logic;
            COL   : out std_logic_vector(2 downto 0);
            K     : out std_logic_vector(3 downto 0)
        );
    end component;

    constant MCLK_PERIOD      : time := 20 ns;
    constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

    signal sClk, sRESET, sKAck, sKval : std_logic;
    signal sROW, sK                   : std_logic_vector(3 downto 0);
    signal sCOL                       : std_logic_vector(2 downto 0);

begin
    UUT : KeyDecode_Top port map(sClk, sRESET, sROW, sKAck, sKval, sCOL, sK);

    clk_gen : process
    begin
        sClk <= '0';
        wait for MCLK_HALF_PERIOD;
        sClk <= '1';
        wait for MCLK_HALF_PERIOD;
    end process;

    stimulus : process
    begin
        sRESET <= '1';
        wait for MCLK_PERIOD;
        sRESET <= '0';
        wait for MCLK_PERIOD;

        --read first row
        sROW  <= "0001";
        sKAck <= '0';
        wait for MCLK_PERIOD;

        --wait ack
        sKAck <= '0';
        wait for MCLK_PERIOD;

        --receive ack
        sKAck <= '1';
        wait for MCLK_PERIOD;

        --wait ack
        sROW  <= "0100";
        sKAck <= '1';
        wait for MCLK_PERIOD;

        --read second row
        sROW  <= "0100";
        sKAck <= '0';
        wait for MCLK_PERIOD;

        --recieve ack
        sKAck <= '1';
        wait for MCLK_PERIOD;

        --read third row
        sROW  <= "0100";
        sKAck <= '0';
        wait for MCLK_PERIOD;

        --recieve ack
        sKAck <= '1';
        wait for MCLK_PERIOD;

        --read fourth row
        sROW  <= "0100";
        sKAck <= '0';
        wait for MCLK_PERIOD;

        --receive ack
        sKAck <= '1';
        wait for MCLK_PERIOD;

        wait;
    end process;
end;
