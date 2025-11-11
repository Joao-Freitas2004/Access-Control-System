library ieee;
use ieee.std_logic_1164.all;

entity Registo is
	port (
		D   : in std_logic_vector(3 downto 0);
		CLR : in std_logic;
		CLK : in std_logic;
		Q   : out std_logic_vector(3 downto 0));
end entity;

architecture arq_Registo of Registo is
	component FFD
		port (
			CLK   : in std_logic;
			RESET : in std_logic;
			SET   : in std_logic;
			D     : in std_logic;
			EN    : in std_logic;
			Q     : out std_logic
		);
	end component;
begin
	FFD_1 : FFD port map(CLK, CLR, '0', D(0), '1', Q(0));
	FFD_2 : FFD port map(CLK, CLR, '0', D(1), '1', Q(1));
	FFD_3 : FFD port map(CLK, CLR, '0', D(2), '1', Q(2));
	FFD_4 : FFD port map(CLK, CLR, '0', D(3), '1', Q(3));
end;
