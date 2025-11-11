library ieee;
use ieee.std_logic_1164.all;

entity Mux4x2 is
	port (
		S1, S0, X3, X2, X1, X0 : in std_logic;
		Y                      : out std_logic
	);
end entity;

architecture arq_Mux4x2 of Mux4x2 is
begin
	Y <= (X0 and not S1 and not S0) or (X1 and not S1 and S0) or (X2 and S1 and not S0) or (X3 and S1 and S0);
end;
