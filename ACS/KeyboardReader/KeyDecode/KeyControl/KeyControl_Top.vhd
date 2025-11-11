library ieee;
use ieee.std_logic_1164.all;

entity KeyControl_Top is
	port (
		RESET  : in std_logic;
		clk    : in std_logic;
		KPress : in std_logic;
		KAck   : in std_logic;
		Kval   : out std_logic;
		KScan  : out std_logic
	);
end entity;

architecture behavioral of KeyControl_Top is
	type STATE_TYPE is (SCANNING, PRESSING, WAITING);

	signal CurrentState, Nextstate : STATE_TYPE;
begin
	CurrentState <= SCANNING when RESET = '1' else NextState when rising_edge(clk);

	GenerateNextstate :
	process (CurrentState, KAck, KPress)
	begin
		case CurrentState is
			when SCANNING =>
				if (KPress = '1') then
					NextState      <= PRESSING;
				else NextState <= SCANNING;
				end if;

			when PRESSING =>
				if (KAck = '1') then
					NextState      <= WAITING;
				else NextState <= PRESSING;
				end if;

			when WAITING =>
				if (KAck = '1' or KPress = '1') then
					NextState      <= WAITING;
				else NextState <= SCANNING;
				end if;
		end case;
	end process;

	KScan <= '1' when (KPress = '0' and CurrentState = SCANNING) else '0';
	Kval  <= '1' when (CurrentState = PRESSING) else '0';
end;
