library ieee;
use ieee.std_logic_1164.all;

entity KeyDecode_Top is
	port (
		clk   : in std_logic;
		RESET : in std_logic;
		ROW   : in std_logic_vector(3 downto 0);
		KAck  : in std_logic;
		Kval  : out std_logic;
		COL   : out std_logic_vector(2 downto 0);
		K     : out std_logic_vector(3 downto 0)
	);
end entity;

architecture arq_KeyDecode of KeyDecode_Top is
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

	component KeyControl_Top is
		port (
			RESET  : in std_logic;
			clk    : in std_logic;
			KPress : in std_logic;
			KAck   : in std_logic;
			Kval   : out std_logic;
			KScan  : out std_logic
		);
	end component;

	signal S_KPress, S_KScan : std_logic;
begin
	KeyScan    : KeyScan_Top port map(clk, RESET, S_KScan, ROW, K, S_KPress, COL);
	KeyControl : KeyControl_Top port map(RESET, clk, S_KPress, KAck, Kval, S_KScan);
end;
