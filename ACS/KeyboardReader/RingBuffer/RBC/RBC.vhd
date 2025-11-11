library ieee;
use ieee.std_logic_1164.all;

entity RBC is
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
end entity;

architecture behavioral of RBC is
    type STATE_TYPE is (IDLE, GETTING, INC_GET, SEL_PUT, PUTTING, INC_PUT, WAITING);

    signal CurrentState, Nextstate : STATE_TYPE;
begin
    CurrentState <= IDLE when reset = '1' else NextState when rising_edge(clk);

    GenerateNextstate :
    process (CurrentState, cts, empty, dav, full)
    begin
        case CurrentState is
            when IDLE =>
                if (cts = '1' and empty = '0') then
                    NextState <= GETTING;
                elsif (dav = '1' and full = '0') then
                    NextState      <= SEL_PUT;
                else NextState <= IDLE;
                end if;

            when GETTING =>
                if (cts = '0') then
                    NextState      <= INC_GET;
                else NextState <= GETTING;
                end if;

            when INC_GET =>
                NextState <= IDLE;

            when SEL_PUT =>
                NextState <= PUTTING;

            when PUTTING =>
                NextState <= INC_PUT;

            when INC_PUT =>
                NextState <= WAITING;

            when WAITING =>
                if (dav = '0') then
                    NextState      <= IDLE;
                else NextState <= WAITING;
                end if;
        end case;
    end process;

    wrReg  <= '1' when (CurrentState = GETTING) else '0';
    incGet <= '1' when (CurrentState = INC_GET) else '0';
    selPut <= '1' when (CurrentState = SEL_PUT or CurrentState = PUTTING) else '0';
    wrRam  <= '1' when (CurrentState = PUTTING) else '0';
    incPut <= '1' when (CurrentState = INC_PUT) else '0';
    dac    <= '1' when (CurrentState = WAITING) else '0';
end;
