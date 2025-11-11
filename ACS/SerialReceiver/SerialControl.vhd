library ieee;
use ieee.std_logic_1164.all;

entity SerialControl is
	port (
		reset  : in std_logic;
		clk    : in std_logic;
		enRX   : in std_logic;
		accept : in std_logic;
		eq5    : in std_logic;
		busy   : out std_logic;
		DXVal  : out std_logic;
		wr     : out std_logic;
		clr    : out std_logic
	);
end entity;

architecture behavioral of SerialControl is
	type STATE_TYPE is (IDLE, STARTED, FINISHED, SENDING, WAITING);

	signal CurrentState, NextState : STATE_TYPE;
begin
	CurrentState <= IDLE when reset = '1' else NextState when rising_edge(clk);

	GenerateNextState :
	process (CurrentState, enRx, eq5, accept)
	begin
		case CurrentState is
			when IDLE =>
				if (enRx = '1') then
					NextState      <= STARTED;
				else NextState <= IDLE;
				end if;
			when STARTED =>
				if (enRx = '1') then
					NextState      <= STARTED;
				else NextState <= FINISHED;
				end if;
			when FINISHED =>
				if (eq5 = '1') then
					NextState      <= SENDING;
				else NextState <= IDLE;
				end if;
			when SENDING =>
				if (accept = '1') then
					NextState      <= WAITING;
				else NextState <= SENDING;
				end if;
			when WAITING =>
				if (accept = '1') then
					NextState      <= WAITING;
				else NextState <= IDLE;
				end if;
		end case;
	end process;

	clr   <= '1' when (CurrentState = IDLE) else '0';
	wr    <= '1' when (CurrentState = STARTED) else '0';
	DXVal <= '1' when (CurrentState = SENDING) else '0';
	busy  <= '1' when (CurrentState = SENDING) else '0';
end;
