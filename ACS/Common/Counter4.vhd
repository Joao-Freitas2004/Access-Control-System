library ieee;
use ieee.std_logic_1164.all;

entity Counter4 is
	port (
		CLK : in std_logic;
		CE  : in std_logic;
		RES : in std_logic;
		CNT : out std_logic_vector(3 downto 0)
	);
end entity;

architecture arq_Counter4 of Counter4 is
	component Registo
		port (
			D   : in std_logic_vector(3 downto 0);
			CLR : in std_logic;
			CLK : in std_logic;
			Q   : out std_logic_vector(3 downto 0)
		);
	end component;

	component Adder4
		port (
			A    : in std_logic_vector (3 downto 0);
			B    : in std_logic_vector (3 downto 0);
			CIN  : in std_logic;
			S    : out std_logic_vector (3 downto 0);
			COUT : out std_logic
		);
	end component;

	signal x, y, z : std_logic_vector(3 downto 0);
begin
	z <= "0001" when (CE = '1') else "0000";

	Adder1   : Adder4 port map(x, z, '0', y);
	Registo1 : Registo port map(y, RES, CLK, x);

	CNT <= x;
end;
