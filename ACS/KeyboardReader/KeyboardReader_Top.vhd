library ieee;
use ieee.std_logic_1164.all;

entity KeyboardReader_Top is
	port (
		clk   : in std_logic;
		RESET : in std_logic;
		ROW   : in std_logic_vector(3 downto 0);
		KAck  : in std_logic;
		Dval  : out std_logic;
		COL   : out std_logic_vector(2 downto 0);
		K     : out std_logic_vector(3 downto 0)
	);
end entity;

architecture arq_KeyboardReader of KeyboardReader_Top is
	component CLKDIV is
		generic (div : natural := 50000000);
		port (
			clk_in  : in std_logic;
			clk_out : out std_logic
		);
	end component;

	component KeyDecode_Top
		port (
			clk   : in std_logic;
			RESET : in std_logic;
			ROW   : in std_logic_vector(3 downto 0);
			KAck  : in std_logic;
			Kval  : out std_logic;
			COL   : out std_logic_vector(2 downto 0);
			K     : out std_logic_vector(3 downto 0)
		);
	end component;

	component RingBuffer_Top is
		port (
			clk   : in std_logic;
			reset : in std_logic;
			din   : in std_logic_vector(3 downto 0);
			dav   : in std_logic;
			cts   : in std_logic;
			dout  : out std_logic_vector(3 downto 0);
			wReg  : out std_logic;
			dac   : out std_logic
		);
	end component;

	component OutputBuffer_Top is
		port (
			clk    : in std_logic;
			reset  : in std_logic;
			din    : in std_logic_vector(3 downto 0);
			load   : in std_logic;
			ack    : in std_logic;
			dout   : out std_logic_vector(3 downto 0);
			obFree : out std_logic;
			dVal   : out std_logic
		);
	end component;

	signal kClk, sCts, sKval, sWreg, sDac : std_logic;
	signal sK, sQ                         : std_logic_vector(3 downto 0);
begin
	UCLK : CLKDIV generic map(200000) port map(clk_in => clk, clk_out => kClk);
	KDEC : KeyDecode_Top port map(kClk, RESET, ROW, sDac, sKval, COL, sK);
	RB   : RingBuffer_Top port map(clk, RESET, sK, sKval, sCts, sQ, sWreg, sDac);
	OB   : OutputBuffer_Top port map(clk, RESET, sQ, sWreg, KAck, K, sCts, Dval);
end;
