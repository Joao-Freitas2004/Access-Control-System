library ieee;
use ieee.std_logic_1164.all;

entity SerialReceiverTop is
	port (
		reset  : in std_logic;
		SDX    : in std_logic;
		clk    : in std_logic;
		sclk   : in std_logic;
		nSS    : in std_logic;
		accept : in std_logic;
		busy   : out std_logic;
		Data   : out std_logic_vector(4 downto 0);
		DXVal  : out std_logic
	);
end entity;

architecture arq_SerialReceiverTop of SerialReceiverTop is
	component SerialControl
		port (
			reset  : in std_logic;
			clk    : in std_logic;
			enRX   : in std_logic;
			accept : in std_logic;
			eq5    : in std_logic;
			busy   : out std_logic;
			DXVal  : out std_logic;
			wr     : out std_logic;
			clr    : out std_logic
		);
	end component;

	component Counter4 is
		port (
			CLK : in std_logic;
			CE  : in std_logic;
			RES : in std_logic;
			CNT : out std_logic_vector(3 downto 0)
		);
	end component;

	component ShiftRegister
		port (
			reset  : in std_logic;
			data   : in std_logic;
			clk    : in std_logic;
			enable : in std_logic;
			q      : out std_logic_vector(4 downto 0)
		);
	end component;

	signal clr_sig, wr_sig, ss_sig, eq5_sig : std_logic;
	signal count_sig                        : std_logic_vector(3 downto 0);
begin
	SerialControl1 : SerialControl port map(reset, clk, ss_sig, accept, eq5_sig, busy, DXVal, wr_sig, clr_sig);
	-- software clock is used for counter and shift register
	Counter1       : Counter4 port map(sclk, '1', clr_sig, count_sig);
	ShiftRegister1 : ShiftRegister port map(reset, SDX, sclk, wr_sig, Data);

	-- 0101
	eq5_sig <= not count_sig(3) and count_sig(2) and not count_sig(1) and count_sig(0);
	ss_sig  <= not nSS;
end;
