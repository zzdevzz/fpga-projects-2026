library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library unisim;
use unisim.vcomponents.all;
library basic;
use basic.all;
library I2C;
use I2C.all;

entity top is
  Port ( 
    clock_100: in std_logic;
--    reset: in std_logic;
	BTNL: in std_logic; --start loader
	BTNC: in std_logic; --reset
	LED_0: out std_logic;
	LED_1: out std_logic;
	LED_2: out std_logic;
	SCL: out std_logic;
    SDA: inout std_logic 
  );
end top;

architecture Behavioral of top is
    
    --CHANGE HERE for loader of array items
    constant C_number_of_array_items : integer := 12;
    	
	signal s_BTNL_edge : std_logic;
	signal s_BTNC : std_logic;
	
	signal s_I2C_BUSY: std_logic;
	signal s_I2C_DONE: std_logic;
	signal s_I2C_NACK: std_logic;
	
	signal s_I2C_addr: std_logic_vector(7 downto 0);
	signal s_I2C_reg_addr: std_logic_vector(7 downto 0);
	signal s_result_index : integer range 0 to C_number_of_array_items;
	
	signal s_data_write_0: std_logic_vector(31 downto 0);
	signal s_data_write_1: std_logic_vector(31 downto 0);
	signal s_data_write_2: std_logic_vector(31 downto 0);
	signal s_data_write_3: std_logic_vector(31 downto 0);
	
	signal s_data_read_0: std_logic_vector(31 downto 0);
	signal s_data_read_1: std_logic_vector(31 downto 0);
	signal s_data_read_2: std_logic_vector(31 downto 0);
	signal s_data_read_3: std_logic_vector(31 downto 0);
	
	signal s_num_of_bytes: std_logic_vector(4 downto 0);
	signal s_I2C_Start_Command: std_logic;
	
	signal s_I2C_loader_finished: std_logic;
	signal s_I2C_loader_busy: std_logic;
	signal s_I2C_loader_completed_once: std_logic;
	signal s_I2C_All_Data_Ready : std_logic;
	
	signal s_I2C_read_ready: std_logic;
	signal s_state_debug: std_logic_vector(3 downto 0);
	
	signal s_SDA_IN: std_logic;
	signal s_SDA_OUT: std_logic;
	signal s_SDA_OE: std_logic;

begin
    
    BTNC_Reset_Debounce: entity basic.debounce_edges
        generic map (
            timeout_cycles => 1000
        )
        port map (
            clk               => clock_100,
            switch            => BTNC,
            switch_debounced  => s_BTNC,
            switch_rising_edge => open,
            switch_falling_edge => open
        );
	
	BTNL_Start_Loader: entity basic.debounce_edges
        generic map (
            timeout_cycles => 1000
        )
        port map (
            clk               => clock_100,
            switch            => BTNL,
            switch_debounced  => open,
            switch_rising_edge => s_BTNL_edge,
            switch_falling_edge => open
        );
      
	I2C_Data_Loader: entity I2C.I2C_Multi_Byte_Loader
	  Generic map(
	    num_of_array_items => C_number_of_array_items
	  )
	  Port map( 
		clock_100   => clock_100,
		start_loader => s_BTNL_edge,
		
		-- HOOK TO I2C MASTER so it knows when commands should be sent
		I2C_BUSY => s_I2C_BUSY,
		I2C_DONE => s_I2C_DONE,
		I2C_NACK => s_I2C_NACK,
		
		-- HOOK TO I2C MASTER this is the data going in.
		I2C_addr => s_I2C_addr,
		I2C_reg_addr => s_I2C_reg_addr,
		I2C_Read_Result_Index => s_result_index,
		
		data_write_0 => s_data_write_0,
		data_write_1 => s_data_write_1,
		data_write_2 => s_data_write_2,
		data_write_3 => s_data_write_3,
		
		num_of_bytes => s_num_of_bytes,
		I2C_Start_Command => s_I2C_Start_Command,
		
		-- CAN BE LEFT OPEN
		I2C_Loader_finished => s_I2C_loader_finished,
		I2C_Loader_busy => s_I2C_loader_busy,
		I2C_Loader_completed_once => s_I2C_loader_completed_once
	  );
		
	I2C_Master: entity I2C.I2C_Multi_Byte_Master 
		  Port map( 
			clock_100 => clock_100,
			reset => s_BTNC,
			
			I2C_start => s_I2C_Start_Command,
			I2C_addr => s_I2C_addr,
			I2C_reg_addr => s_I2C_reg_addr,
			
			byte_count => s_num_of_bytes,
			
			data_write_0 => s_data_write_0,
			data_write_1 => s_data_write_1,
			data_write_2 => s_data_write_2,
			data_write_3 => s_data_write_3,
			
			data_read_0 => s_data_read_0,
			data_read_1 => s_data_read_1,
			data_read_2 => s_data_read_2,
			data_read_3 => s_data_read_3,
			
			--status
			I2C_Busy => s_I2C_BUSY,
			I2C_Done => s_I2C_DONE,
			I2C_NACK => s_I2C_NACK,
			I2C_read_ready => s_I2C_read_ready,
			state_debug => s_state_debug,
			
			--I2C Pins
			SCL => SCL,
			SDA_IN => s_SDA_IN,
			SDA_OUT => s_SDA_OUT,
			SDA_OE => s_SDA_OE

		  );
		  
     I2C_Read_Data_Storage: entity I2C.I2C_Master_Storage 
        generic map(
            I2C_number_of_arrays => C_number_of_array_items
            )
        port map(
            clk => clock_100,
            reset => s_BTNC,
            result_index => s_result_index,
            I2C_read_ready => s_I2C_read_ready,
            I2C_Reg_addr => s_I2C_reg_addr,
			I2C_NACK => s_I2C_NACK,
            Data_Read_0 => s_data_read_0,
            I2C_All_Data_Ready => s_I2C_All_Data_Ready
        );


	 SDA_IOBUF_inst : IOBUF
        port map(
            O => s_SDA_IN, -- Out the IOBUF is inside SDA
            I => s_SDA_OUT, -- Inside the IOBUF goes the output of SDA Line
            IO => SDA,
            T => s_SDA_OE
        );
	
	LED_0 <= s_I2C_loader_completed_once;
    LED_1 <= s_I2C_All_Data_Ready;
    
end Behavioral;
