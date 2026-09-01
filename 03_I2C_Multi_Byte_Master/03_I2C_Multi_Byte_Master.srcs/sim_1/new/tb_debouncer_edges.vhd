library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library basic;
use basic.all;

entity tb_debounce_edges is
--  Port ( );
end tb_debounce_edges;

architecture Behavioral of tb_debounce_edges is

	constant clk_period : time := 10 ns; -- 100 MHz
    signal tb_clock : std_logic := '0';
    signal tb_BTNL : std_logic := '0';
    signal tb_BTNL_O : std_logic;
    

begin

    ------------------------------------
    -- DEBOUNCER TEST --
    ------------------------------------
    
    Debouncer_1: entity basic.debounce_edges
        generic map (
            timeout_cycles => 100000
        )
        port map (
            clk               => tb_clock,
            switch            => tb_BTNL,
            switch_debounced  => tb_BTNL_O,
            switch_rising_edge => open,
            switch_falling_edge => open
        );
        
-- System clock driver
    clk_gen : process
    begin
        while true loop
            tb_clock <= '0';
            wait for clk_period / 2;
            tb_clock <= '1';
            wait for clk_period / 2;
        end loop;
    end process;
	
	--BTNL STIM
	BTNL_STIM : process
	begin
		while true loop
            tb_BTNL <= '0';
            wait for 2 ms;
            tb_BTNL <= '1';
            wait for 2 ms;
            tb_BTNL <= '0';
            wait;
		end loop;
	end process;
	


end Behavioral;
