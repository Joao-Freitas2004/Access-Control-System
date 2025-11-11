library ieee;
use ieee.std_logic_1164.all;

entity Decoder2x4 is
	port (
		S1, S0     : in std_logic;
		O0, O1, O2 : out std_logic
	);
end entity;

architecture arq_Decoder2x4 of Decoder2x4 is
begin
	O0 <= not S1 and not S0;
	O1 <= not S1 and S0;
	O2 <= S1 and not S0;
end;
