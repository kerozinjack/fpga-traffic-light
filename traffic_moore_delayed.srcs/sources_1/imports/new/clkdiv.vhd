----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 29.10.2026 13:51:04
-- Design Name: 
-- Module Name: clkdiv - Behavioral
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
use IEEE.NUMERIC_STD.ALL;
use IEEE.std_logic_unsigned.all;


entity clkdiv is
    generic(
        D: natural :=27
    );
    Port ( mclk : in STD_LOGIC;
           clr : in STD_LOGIC;
           clk_1hz : out STD_LOGIC );
end clkdiv;

architecture Behavioral of clkdiv is
    signal cnt: STD_LOGIC_VECTOR(D-1 downto 0);  
begin
    process(mclk,clr)
    begin
        if clr = '1' then
            cnt <= (others => '0');
        elsif (mclk'event and mclk = '1') then
            cnt <= cnt + 1;
        end if;
    end process;
    clk_1hz <= cnt(D-1); 
end Behavioral;
