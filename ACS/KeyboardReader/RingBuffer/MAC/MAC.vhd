library ieee;
use ieee.std_logic_1164.all;

entity MAC is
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
end entity;

architecture arq_MAC of MAC is
    component Counter4
        port (
            CLK : in std_logic;
            CE  : in std_logic;
            RES : in std_logic;
            CNT : out std_logic_vector(3 downto 0)
        );
    end component;

    component FFD is
        port (
            CLK   : in std_logic;
            RESET : in std_logic;
            SET   : in std_logic;
            D     : in std_logic;
            EN    : in std_logic;
            Q     : out std_logic
        );
    end component;

    signal iPut, iGet, addr4       : std_logic_vector(3 downto 0);
    signal putEqGet, enReg, wasPut : std_logic := '0';
begin
    putCounter : Counter4 port map(clk, incPut, reset, iPut);
    getCounter : Counter4 port map(clk, incGet, reset, iGet);
    reg        : FFD port map(clk, reset, '0', incPut, enReg, wasPut);

    enReg <= incPut or incGet;
    -- wasPut   <= '0' when (reset = '1') else incPut when (incPut = '1' or incGet = '1') else wasPut;
    putEqGet <= (iPut(0) xnor iGet(0)) and (iPut(1) xnor iGet(1)) and (iPut(2) xnor iGet(2));
    full     <= putEqGet and wasPut;
    empty    <= putEqGet and not wasPut;
    addr4    <= iPut when (put = '1') else iGet;

    addr(0) <= addr4(0);
    addr(1) <= addr4(1);
    addr(2) <= addr4(2);
end;
