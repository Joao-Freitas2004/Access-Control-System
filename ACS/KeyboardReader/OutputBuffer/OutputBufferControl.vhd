library ieee;
use ieee.std_logic_1164.all;

entity OutputBufferControl is
    port (
        clk    : in std_logic;
        reset  : in std_logic;
        load   : in std_logic;
        ack    : in std_logic;
        wReg   : out std_logic;
        obFree : out std_logic;
        dVal   : out std_logic
    );
end entity;

architecture behavioral of OutputBufferControl is
    type STATE_TYPE is (IDLE, WRITING, SIGNALING, WAITING);

    signal CurrentState, Nextstate : STATE_TYPE;
begin
    CurrentState <= IDLE when reset = '1' else NextState when rising_edge(clk);

    GenerateNextstate :
    process (CurrentState, load, ack)
    begin
        case CurrentState is
            when IDLE =>
                if (load = '1') then
                    NextState      <= WRITING;
                else NextState <= IDLE;
                end if;

            when WRITING =>
                if (load = '0') then
                    NextState      <= SIGNALING;
                else NextState <= WRITING;
                end if;

            when SIGNALING =>
                if (ack = '1') then
                    NextState      <= WAITING;
                else NextState <= SIGNALING;
                end if;

            when WAITING =>
                if (ack = '0') then
                    NextState      <= IDLE;
                else NextState <= WAITING;
                end if;
        end case;
    end process;

    obFree <= '1' when (CurrentState = IDLE) else '0';
    wReg   <= '1' when (CurrentState = WRITING) else '0';
    dVal   <= '1' when (CurrentState = SIGNALING) else '0';
end;
