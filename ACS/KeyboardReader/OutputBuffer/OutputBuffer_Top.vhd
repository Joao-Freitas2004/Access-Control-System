library ieee;
use ieee.std_logic_1164.all;

entity OutputBuffer_Top is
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
end entity;

architecture arq_OutputBuffer of OutputBuffer_Top is
    component OutputBufferControl is
        port (
            clk    : in std_logic;
            reset  : in std_logic;
            load   : in std_logic;
            ack    : in std_logic;
            wReg   : out std_logic;
            obFree : out std_logic;
            dVal   : out std_logic
        );
    end component;

    component Registo
        port (
            D   : in std_logic_vector(3 downto 0);
            CLR : in std_logic;
            CLK : in std_logic;
            Q   : out std_logic_vector(3 downto 0)
        );
    end component;

    signal sWreg : std_logic;
begin
    BuffControl : OutputBufferControl port map(clk, reset, load, ack, sWreg, obFree, dVal);
    OutRegister : Registo port map(din, reset, sWreg, dout);
end;
