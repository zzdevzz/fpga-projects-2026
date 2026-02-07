----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07.02.2026 22:34:48
-- Design Name: 
-- Module Name: Flashy_LED - Behavioral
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

entity Flashy_LED is
  Port (
    clk: in std_logic;
    led: out std_logic_vector(15 downto 0)
   );
end Flashy_LED;

architecture Behavioral of Flashy_LED is

signal counter : integer range 0 to 100_000_000 := 0;
constant counter_max : integer := 100_000_000;
signal led_toggle : std_logic := '0';

begin
process
begin
    if rising_edge(clk) then
        if counter < counter_max then
            counter <= counter + 1;
        else
            counter <= 0;
            led_toggle <= not led_toggle;
        end if;
    end if;
end process;

led <= (others => led_toggle);
    

end Behavioral;
