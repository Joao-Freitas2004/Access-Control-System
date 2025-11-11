library ieee;
use ieee.std_logic_1164.all;

entity SLCDC_Top is
    port (
        reset : in std_logic;
        nSS   : in std_logic;
        clk   : in std_logic;
        sCLK  : in std_logic; -- software clock
        SDX   : in std_logic;
        wrl   : out std_logic;
        dout  : out std_logic_vector(4 downto 0)
    );
end entity;

architecture arq_SLCDC_Top of SLCDC_Top is
    component SerialReceiverTop is
        port (
            reset  : in std_logic;
            SDX    : in std_logic;
            clk    : in std_logic;
            sclk   : in std_logic;
            nSS    : in std_logic;
            accept : in std_logic;
            busy   : out std_logic;
            Data   : out std_logic_vector(4 downto 0);
            DXVal  : out std_logic
        );
    end component;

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

    signal sDval, sAccept, unused : std_logic;
    signal sData                  : std_logic_vector(4 downto 0);
begin
    receiver   : SerialReceiverTop port map(reset, SDX, clk, sCLK, nSS, sAccept, unused, sData, sDval);
    dispatcher : LCD_Dispatcher port map(reset, clk, sDval, sData, wrl, dout, sAccept);
end;
