library ieee;
use ieee.std_logic_1164.all;

entity FullAdder is
	port (
		A    : in std_logic;
		B    : in std_logic;
		CIN  : in std_logic;
		S    : out std_logic;
		COUT : out std_logic
	);
end entity;

architecture arq_fulladder of FullAdder is
begin
	S    <= A xor B xor CIN;
	COUT <= (A and B) or (CIN and A) or (CIN and B);
end;
