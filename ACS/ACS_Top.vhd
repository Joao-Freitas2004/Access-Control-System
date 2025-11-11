library ieee;
use ieee.std_logic_1164.all;

entity ACS_Top is
	port (
		CLK     : in std_logic;
		RESET   : in std_logic;
		MAINT   : in std_logic;
		PSWITCH : in std_logic;
		ROW     : in std_logic_vector(3 downto 0);
		COL     : out std_logic_vector(2 downto 0);
		LCD_EN  : out std_logic;
		LCD     : out std_logic_vector(4 downto 0);
		HEX0    : out std_logic_vector(7 downto 0);
		HEX1    : out std_logic_vector(7 downto 0);
		HEX2    : out std_logic_vector(7 downto 0);
		HEX3    : out std_logic_vector(7 downto 0);
		HEX4    : out std_logic_vector(7 downto 0);
		HEX5    : out std_logic_vector(7 downto 0)
	);
end entity;

architecture arq_ACS of ACS_Top is
	component KeyboardReader_Top is
		port (
			clk   : in std_logic;
			RESET : in std_logic;
			ROW   : in std_logic_vector(3 downto 0);
			KAck  : in std_logic;
			Dval  : out std_logic;
			COL   : out std_logic_vector(2 downto 0);
			K     : out std_logic_vector(3 downto 0)
		);
	end component;

	component UsbPort is
		port (
			inputPort  : in std_logic_vector(7 downto 0);
			outputPort : out std_logic_vector(7 downto 0)
		);
	end component;

	component SLCDC_Top is
		port (
			reset : in std_logic;
			nSS   : in std_logic;
			clk   : in std_logic;
			sCLK  : in std_logic; -- software clock
			SDX   : in std_logic;
			wrl   : out std_logic;
			dout  : out std_logic_vector(4 downto 0)
		);
	end component;

	component SDC_Top is
		port (
			reset   : in std_logic;
			clk     : in std_logic;
			sclk    : in std_logic; -- software clock
			nSS     : in std_logic;
			SDX     : in std_logic;
			sClose  : in std_logic;
			sOpen   : in std_logic;
			pSensor : in std_logic;
			busy    : out std_logic;
			onOff   : out std_logic;
			dout    : out std_logic_vector(4 downto 0)
		);
	end component;

	component door_mecanism is
		port (
			MCLK      : in std_logic;
			RST       : in std_logic;
			onOff     : in std_logic;
			openClose : in std_logic;
			v         : in std_logic_vector(3 downto 0);
			Pswitch   : in std_logic;
			Sopen     : out std_logic;
			Sclose    : out std_logic;
			Pdetector : out std_logic;
			HEX0      : out std_logic_vector(7 downto 0);
			HEX1      : out std_logic_vector(7 downto 0);
			HEX2      : out std_logic_vector(7 downto 0);
			HEX3      : out std_logic_vector(7 downto 0);
			HEX4      : out std_logic_vector(7 downto 0);
			HEX5      : out std_logic_vector(7 downto 0)
		);
	end component;

	-- keyboard reader
	signal kVal, kAck : std_logic;
	signal k          : std_logic_vector(3 downto 0);

	-- usbport
	signal usbPortInput  : std_logic_vector(7 downto 0);
	signal usbPortOutput : std_logic_vector(7 downto 0);

	-- serial emitter
	signal sBusy, sCLK, SDX : std_logic;

	-- slcdc
	signal nLCDsel : std_logic;

	-- sdc
	signal nSDCsel, sOnOff, sOpenClose, sOpen, sClose, sPsensor : std_logic;
	signal sDout                                                : std_logic_vector(4 downto 0);
	signal sV                                                   : std_logic_vector(3 downto 0);
begin
	KBReader : KeyboardReader_Top port map(CLK, RESET, ROW, kAck, kVal, COL, k);
	Usb      : UsbPort port map(usbPortInput, usbPortOutput);
	SLCDC    : SLCDC_Top port map(RESET, nLCDsel, CLK, sCLK, SDX, LCD_EN, LCD);
	SDC      : SDC_Top port map(reset, CLK, sCLK, nSDCsel, SDX, sClose, sOpen, sPsensor, sBusy, sOnOff, sDout);
	Door     : door_mecanism port map(CLK, reset, sOnOff, sOpenClose, sV, PSWITCH, sOpen, sClose, sPsensor, HEX0, HEX1, HEX2, HEX3, HEX4, HEX5);

	sOpenClose     <= sDout(0);
	sV(3 downto 0) <= sDout(4 downto 1);

	kAck    <= usbPortOutput(7);
	sCLK    <= usbPortOutput(4);
	SDX     <= usbPortOutput(3);
	nSDCsel <= usbPortOutput(1);
	nLCDsel <= usbPortOutput(0);

	usbPortInput(7)          <= MAINT;
	usbPortInput(6)          <= sBusy;
	usbPortInput(4)          <= kVal;
	usbPortInput(3 downto 0) <= k(3 downto 0);
end;
