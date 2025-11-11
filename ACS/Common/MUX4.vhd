library ieee;
use ieee.std_logic_1164.all;

entity MUX4 is
    port (
        A   : in std_logic_vector(3 downto 0);
        B   : in std_logic_vector(3 downto 0);
        sel : in std_logic;
        O   : out std_logic_vector(3 downto 0)
    );
end entity;

architecture arq_mux4 of mux4 is
begin
    O(0) <= (not sel and A(0)) or (sel and B(0));
    O(1) <= (not sel and A(1)) or (sel and B(1));
    O(2) <= (not sel and A(2)) or (sel and B(2));
    O(3) <= (not sel and A(3)) or (sel and B(3));
end;
