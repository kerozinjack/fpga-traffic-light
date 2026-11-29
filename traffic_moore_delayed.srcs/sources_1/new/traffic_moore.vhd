----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12.11.2026 13:25:16
-- Design Name: 
-- Module Name: traffic_moore - Behavioral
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
use IEEE.STD_LOGIC_unsigned.ALL;
use IEEE.math_real.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity traffic_moore_delayed is
generic (N: natural :=3);
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           led : out STD_LOGIC_VECTOR (N-1 downto 0));
end traffic_moore_delayed;

architecture Behavioral of traffic_moore_delayed is
    type eg_state_type is (S0, S1, S2, S3);
    signal state_reg, state_next: eg_state_type;
    -- delay
    constant C_SEC6: natural := 6; 
    constant C_SEC3: natural := 3; 
    constant C_BIT_WIDTH : integer := 
        integer(ceil(log2(real(C_SEC6))));
    signal cnt: STD_LOGIC_VECTOR(C_BIT_WIDTH downto 0):= (others => '0');
    
begin
    -- statusz regiszter
    process(clk, reset)
    begin
        if(reset='1') then
            state_reg <= S0;
        elsif (rising_edge(clk)) then 
            state_reg <= state_next;
            case state_reg is
            when S0 =>
                if cnt < C_SEC6-1 then 
                    state_reg <= S0;
                    cnt <= cnt+1;
                else
                    state_reg <= S1;
                    cnt <= (others => '0');
                end if;
            when S1 =>
                if cnt < C_SEC3-1 then 
                    state_reg <= S1;
                    cnt <= cnt+1;
                else
                    state_reg <= S2;
                    cnt <= (others => '0');
                end if;
            when S2 =>
                if cnt < C_SEC6-1 then 
                    state_reg <= S2;
                    cnt <= cnt+1;
                else
                    state_reg <= S3;
                    cnt <= (others => '0');
                end if;
            when S3 =>
                if cnt < C_SEC3-1 then 
                    state_reg <= S3;
                    cnt <= cnt+1;
                else
                    state_reg <= S0;
                    cnt <= (others => '0');
                end if;
            end case;
        end if;
    end process;
    -- dekodolo logika/output logika ledekre
    process(state_reg)
    begin
        case state_reg is
            when S0 =>
                led(N-1 downto 0) <= "100"; -- Piros
            when S1 =>
                led(N-1 downto 0) <= "110"; -- Piros Sárga
            when S2 =>
                led(N-1 downto 0) <= "001"; -- Zöld
            when S3 =>
                led(N-1 downto 0) <= "010"; -- Sárga
        end case;
    end process;
end Behavioral;
