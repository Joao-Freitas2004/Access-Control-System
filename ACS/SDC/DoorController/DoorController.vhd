library ieee;
use ieee.std_logic_1164.all;

entity DoorController is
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
end entity;

architecture behavioral of DoorController is
    type STATE_TYPE is (IDLE, CLOSING, OPENING, WAITING);

    signal CurrentState, NextState : STATE_TYPE;
begin
    CurrentState <= IDLE when RESET = '1' else NextState when rising_edge(clk);

    GenerateNextState :
    process (CurrentState, Dval, Din(0), Sopen, Sclose, Psensor)
    begin
        case CurrentState is
            when IDLE =>
                if (Dval = '1' and Din(0) = '1') then
                    NextState <= OPENING;
                elsif (Dval = '1' and Din(0) = '0') then
                    NextState      <= CLOSING;
                else NextState <= IDLE;
                end if;
            when OPENING =>
                if (Sopen = '1' and Din(0) = '1') then
                    NextState <= WAITING;
                elsif (Sopen = '1' and Din(0) = '0') then
                    NextState      <= CLOSING;
                else NextState <= OPENING;
                end if;
            when CLOSING =>
                if (Psensor = '1') then
                    NextState <= OPENING;
                elsif (Sclose = '1') then
                    NextState      <= WAITING;
                else NextState <= CLOSING;
                end if;
            when WAITING =>
                if (Dval = '1') then
                    NextState      <= WAITING;
                else NextState <= IDLE;
                end if;
        end case;
    end process;

    done    <= '1' when (CurrentState = WAITING) else '0';
    OnOff   <= '1' when ((CurrentState = CLOSING and Sclose = '0') or (CurrentState = OPENING and Sopen = '0')) else '0';
    Dout(0) <= '1' when (CurrentState = OPENING) else '0';
    Dout(1) <= Din(1);
    Dout(2) <= Din(2);
    Dout(3) <= Din(3);
    Dout(4) <= Din(4);
end;
