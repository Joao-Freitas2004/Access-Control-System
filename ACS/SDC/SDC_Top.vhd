library ieee;
use ieee.std_logic_1164.all;

entity SDC_Top is
    port (
        reset   : in std_logic;
        clk     : in std_logic;
        sclk    : in std_logic; -- software clock
        nSS     : in std_logic;
        SDX     : in std_logic;
        sClose  : in std_logic;
        sOpen   : in std_logic;
        pSensor : in std_logic;
        busy    : out std_logic;
        onOff   : out std_logic;
        dout    : out std_logic_vector(4 downto 0)
    );
end entity;

architecture arq_SDC of SDC_Top is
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

    signal sDxVal, sDone : std_logic;
    signal sD            : std_logic_vector(4 downto 0);
begin
    receiver   : SerialReceiverTop port map(reset, sdx, clk, sclk, nSS, sDone, busy, sD, sDxVal);
    controller : DoorController port map(clk, reset, sDxVal, sD, sClose, sOpen, pSensor, onOff, dout, sDone);
end;
