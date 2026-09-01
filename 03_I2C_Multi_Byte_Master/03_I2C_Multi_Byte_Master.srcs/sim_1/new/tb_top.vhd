library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library I2C;
use I2C.all;

entity tb_top is
--  Port ( );
end tb_top;

architecture Behavioral of tb_top is

    component top is
        Port ( 
            clock_100: in std_logic;
--            reset: in std_logic;
            BTNL: in std_logic; --start loader
            BTNC: in std_logic; --reset
            LED_0: out std_logic;
            LED_1: out std_logic;
            LED_2: out std_logic;
            SCL: out std_logic;
            SDA: inout std_logic 
          );
    end component;
	
	component I2C_BCP_Slave is
    Port (
        clock_100: in std_logic;   
        SCL: in std_logic; --100Khz Clock
        SDA : inout std_logic; 
        Reset : in std_logic --if reset is active then make it go to idle state again and clear registers.
		);
	end component;
    
    constant clk_period : time := 10 ns; -- 100 MHz
    signal tb_clock : std_logic := '0';
    
    signal tb_BTNL : std_logic; --start loader
    signal tb_BTNC : std_logic; --reset
    
    signal tb_SCL : std_logic;
    signal tb_SDA : std_logic;

begin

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
    
    DUT: top
    port map(
            clock_100 => tb_clock,
            BTNL => tb_BTNL, --start loader
            BTNC => tb_BTNC, --reset
            LED_0 => open,
            LED_1 => open,
            LED_2 => open,
            SCL => tb_SCL,
            SDA => tb_SDA 
    );

    I2C_Slave: I2C_BCP_Slave 
		  Port map( 
			clock_100 => tb_clock,
            SCL => tb_SCL,
            SDA => tb_SDA,
            Reset => tb_BTNC --if reset is active then make it go to idle state again and clear registers.
		  );

    --BTNL STIM START LOADER
	BTNL_STIM : process
	begin
		while true loop
            tb_BTNL <= '0';
            wait for 1 ms;
            tb_BTNL <= '1';
            wait for 50 us;
            tb_BTNL <= '0';
            wait;
		end loop;
	end process;
	
	--BTNC STIM RESET
	BTNC_STIM : process
	begin
		while true loop
            tb_BTNC <= '0';
            wait for 8 ms;
            tb_BTNC <= '1';
            wait for 500 us;
            tb_BTNC <= '0';
            wait;
		end loop;
	end process;
	
	
	--I2C Pull Up Model
	tb_SDA <= 'H';


end Behavioral;
