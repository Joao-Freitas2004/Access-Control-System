library ieee;
use ieee.std_logic_1164.all;

entity RingBuffer_Top is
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
end entity;

architecture arq_RingBuffer of RingBuffer_Top is
    component RBC is
        port (
            clk    : in std_logic;
            reset  : in std_logic;
            dav    : in std_logic;
            cts    : in std_logic;
            full   : in std_logic;
            empty  : in std_logic;
            wrRam  : out std_logic;
            selPut : out std_logic;
            incPut : out std_logic;
            incGet : out std_logic;
            wrReg  : out std_logic;
            dac    : out std_logic
        );
    end component;

    component MAC is
        port (
            clk    : in std_logic;
            reset  : in std_logic;
            put    : in std_logic;
            incPut : in std_logic;
            incGet : in std_logic;
            full   : out std_logic;
            empty  : out std_logic;
            addr   : out std_logic_vector(2 downto 0)
        );
    end component;

    component RAM is
        generic (
            ADDRESS_WIDTH : natural := 3;
            DATA_WIDTH    : natural := 4
        );
        port (
            address : in std_logic_vector(ADDRESS_WIDTH - 1 downto 0);
            wr      : in std_logic;
            din     : in std_logic_vector(DATA_WIDTH - 1 downto 0);
            dout    : out std_logic_vector(DATA_WIDTH - 1 downto 0)
        );
    end component;

    signal sWr, sSelPut, sIncPut, sIncGet, sFull, sEmpty : std_logic;
    signal sAddr                                         : std_logic_vector(2 downto 0);
begin
    RBCtrl : RBC port map(clk, reset, dav, cts, sFull, sEmpty, sWr, sSelPut, sIncPut, sIncGet, wReg, dac);
    MACtrl : MAC port map(clk, reset, sSelPut, sIncPut, sIncGet, sFull, sEmpty, sAddr);
    RBRam  : RAM port map(sAddr, sWr, din, dout);
end;
