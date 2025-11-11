library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity KeyScan_Top_TB is
end entity;

architecture behavioral of KeyScan_Top_TB is
	component KeyScan_Top is
		port (
			CLK     : in std_logic;
			RESET   : in std_logic;
			K_SCAN  : in std_logic;
			ROW     : in std_logic_vector(3 downto 0);
			K       : out std_logic_vector(3 downto 0);
			K_PRESS : out std_logic;
			COL     : out std_logic_vector(2 downto 0)
		);
	end component;

	constant MCLK_PERIOD      : time := 20 ns;
	constant MCLK_HALF_PERIOD : time := MCLK_PERIOD/2;

	signal sCLK, sRESET, sK_SCAN, sK_PRESS : std_logic;
	signal sROW, sK                        : std_logic_vector(3 downto 0);
	signal sCOL                            : std_logic_vector(2 downto 0);
begin
	UUT : KeyScan_Top port map(sCLK, sRESET, sK_SCAN, sROW, sK, sK_PRESS, sCOL);

	clk_gen : process
	begin
		sCLK <= '0';
		wait for MCLK_HALF_PERIOD;
		sCLK <= '1';
		wait for MCLK_HALF_PERIOD;
	end process;

	stimulus : process
	begin
		sRESET <= '1';
		wait for MCLK_PERIOD;
		sRESET <= '0';

		sK_SCAN <= '1';

		-- first column
		sROW <= "0001"; -- first row
		wait for MCLK_PERIOD;
		sROW <= "0010"; -- second row
		wait for MCLK_PERIOD;
		sROW <= "0100"; -- third row
		wait for MCLK_PERIOD;
		sROW <= "1000"; -- fourth row
		wait for MCLK_PERIOD;

		-- second column
		sROW <= "0001"; -- first row
		wait for MCLK_PERIOD;
		sROW <= "0010"; -- second row
		wait for MCLK_PERIOD;
		sROW <= "0100"; -- third row
		wait for MCLK_PERIOD;
		sROW <= "1000"; -- fourth row
		wait for MCLK_PERIOD;

		-- third column
		sROW <= "0001"; -- first row
		wait for MCLK_PERIOD;
		sROW <= "0010"; -- second row
		wait for MCLK_PERIOD;
		sROW <= "0100"; -- third row
		wait for MCLK_PERIOD;
		sROW <= "1000"; -- fourth row
		wait for MCLK_PERIOD;

		sK_SCAN <= '0';
		wait for MCLK_PERIOD;

		wait;
	end process;
end;
