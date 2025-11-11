library ieee;
use ieee.std_logic_1164.all;

entity LCD_Dispatcher is
	port (
		reset : in std_logic;
		clk   : in std_logic;
		dval  : in std_logic;
		din   : in std_logic_vector(4 downto 0);
		wrl   : out std_logic;
		dout  : out std_logic_vector(4 downto 0);
		done  : out std_logic
	);
end entity;

architecture behavioral of LCD_Dispatcher is
	component Counter4 is
		port (
			CLK : in std_logic;
			CE  : in std_logic;
			RES : in std_logic;
			CNT : out std_logic_vector(3 downto 0)
		);
	end component;

	type STATE_TYPE is (FINISHED, WRITING);

	signal CurrentState, NextState : STATE_TYPE;
	signal count                   : std_logic_vector(3 downto 0);
	signal eq11, reset_counter     : std_logic;
begin
	ctr : Counter4 port map(clk, '1', reset_counter, count);

	CurrentState <= FINISHED when reset = '1' else NextState when rising_edge(clk);

	GenerateNextState :
	process (CurrentState, dval, eq11)
	begin
		case CurrentState is
			when FINISHED =>
				if (dval = '1') then
					NextState      <= WRITING;
				else NextState <= FINISHED;
				end if;
			when WRITING =>
				if (eq11 = '1') then
					NextState      <= FINISHED;
				else NextState <= WRITING;
				end if;
		end case;
	end process;

	reset_counter <= '1' when (CurrentState = FINISHED) else '0';
	done          <= '1' when (CurrentState = FINISHED) else '0';
	wrl           <= '1' when (CurrentState = WRITING) else '0';
	eq11          <= count(3) and not count(2) and count(1) and count(0);
	dout          <= din;
end;
