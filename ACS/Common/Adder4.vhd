library ieee;
use ieee.std_logic_1164.all;

entity Adder4 is
	port (
		A    : in std_logic_vector (3 downto 0);
		B    : in std_logic_vector (3 downto 0);
		CIN  : in std_logic;
		S    : out std_logic_vector (3 downto 0);
		COUT : out std_logic
	);
end entity;

architecture arq_Adder4 of Adder4 is
	component FullAdder
		port (
			A    : in std_logic;
			B    : in std_logic;
			Cin  : in std_logic;
			S    : out std_logic;
			Cout : out std_logic
		);
	end component;

	signal c1, c2, c3 : std_logic;
begin
	FullAdder_1 : FullAdder port map(A(0), B(0), CIN, S(0), c1);
	FullAdder_2 : FullAdder port map(A(1), B(1), c1, S(1), c2);
	FullAdder_3 : FullAdder port map(A(2), B(2), c2, S(2), c3);
	FullAdder_4 : FullAdder port map(A(3), B(3), c3, S(3), COUT);
end;
