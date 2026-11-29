----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 19.11.2026 12:20:47
-- Design Name: 
-- Module Name: traffic_moore_top - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity traffic_moore_top is
    Generic(
        N: positive :=3; 
        D: natural :=27
    );
    Port ( mclk : in STD_LOGIC;
           reset : in STD_LOGIC;
           led : out STD_LOGIC_VECTOR (2 downto 0);
           dialight : out STD_LOGIC_VECTOR(2 downto 0));
end traffic_moore_top;

architecture Behavioral of traffic_moore_top is
    signal clk_1hz_int : STD_LOGIC := '1';
    component clkdiv
        generic ( D: natural := 27);
        Port ( mclk : in STD_LOGIC;
           clr : in STD_LOGIC;
           clk_1hz : out STD_LOGIC );
    end component;
    component traffic_moore_delayed
        generic ( N: natural := 3);
        Port ( clk : in STD_LOGIC ;
           reset : in STD_LOGIC;
           led : out STD_LOGIC_VECTOR (N-1 downto 0));
    end component;
    signal led_sig: STD_LOGIC_VECTOR(N-1 downto 0) := (others => '0');
begin
-- peldanyositasok
    uut1: clkdiv
    generic map ( D => D )
    port map (
        mclk => mclk,
        clr => reset,
        clk_1hz => clk_1hz_int
    );
    uut2: traffic_moore_delayed
    generic map ( N => N )
    port map (
        clk => clk_1hz_int,
        reset => reset,
        led => led_sig
    );
    dialight <= led_sig;
	led <= led_sig;
end Behavioral;
