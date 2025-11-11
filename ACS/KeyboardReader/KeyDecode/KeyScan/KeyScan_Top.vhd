library ieee;
use ieee.std_logic_1164.all;

entity KeyScan_Top is
	port (
		CLK     : in std_logic;
		RESET   : in std_logic;
		K_SCAN  : in std_logic;
		ROW     : in std_logic_vector(3 downto 0);
		K       : out std_logic_vector(3 downto 0);
		K_PRESS : out std_logic;
		COL     : out std_logic_vector(2 downto 0)
	);
end entity;

architecture arq_KeyScan of KeyScan_Top is
	component Counter4
		port (
			CLK : in std_logic;
			CE  : in std_logic;
			RES : in std_logic;
			CNT : out std_logic_vector(3 downto 0)
		);
	end component;

	component Decoder2x4
		port (
			S1, S0     : in std_logic;
			o0, o1, o2 : out std_logic
		);
	end component;

	component Mux4x2
		port (
			S1, S0, X3, X2, X1, X0 : in std_logic;
			Y                      : out std_logic
		);
	end component;

	signal o0_s, o1_s, o2_s, nKPress_s : std_logic;
	signal sCount                      : std_logic_vector(3 downto 0);
begin
	Cont : Counter4 port map(CLK, K_SCAN, RESET, sCount);
	DEC  : Decoder2x4 port map(sCount(3), sCount(2), o0_s, o1_s, o2_s);
	MUX  : Mux4x2 port map(sCount(1), sCount(0), ROW(3), ROW(2), ROW(1), ROW(0), nKPress_s);

	K       <= sCount;
	K_PRESS <= not nKPress_s;

	COL(2) <= not o2_s;
	COL(1) <= not o1_s;
	COL(0) <= not o0_s;
end;
