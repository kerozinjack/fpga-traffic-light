-- Testbench automatically generated online
-- at https://vhdl.lapinoo.net
-- Generation date : Thu, 12 Nov 2026 12:46:28 GMT
-- Request id : cfwk-fed377c2-6af5b52449026

library ieee;
use ieee.std_logic_1164.all;

entity tb_traffic_moore is
    generic (N: natural :=3);
end tb_traffic_moore;

architecture tb of tb_traffic_moore is
    
    component traffic_moore_delayed
        port (clk   : in std_logic;
              reset : in std_logic;
              led   : out std_logic_vector (N-1 downto 0));
    end component;

    signal clk   : std_logic;
    signal reset : std_logic;
    signal led   : std_logic_vector (N-1 downto 0);

    constant TbPeriod : time := 8 ns; -- ***EDIT*** Put right period here
    signal TbClock : std_logic := '0';
    signal TbSimEnded : std_logic := '0';

begin

    dut : traffic_moore_delayed
    port map (clk   => clk,
              reset => reset,
              led   => led);

    -- Clock generation
    TbClock <= not TbClock after TbPeriod/2 when TbSimEnded /= '1' else '0';

    -- ***EDIT*** Check that clk is really your main clock signal
    clk <= TbClock;

    stimuli : process
    begin
        -- ***EDIT*** Adapt initialization as needed

        -- Reset generation
        -- ***EDIT*** Check that reset is really your reset signal
        reset <= '1';
        wait for 100 ns;
        reset <= '0';
        wait for 100 ns;

        -- ***EDIT*** Add stimuli here
        wait for 100 * TbPeriod;

        -- Stop the clock and hence terminate the simulation
        TbSimEnded <= '0';
        wait;
    end process;

end tb;
