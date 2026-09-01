library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity I2C_Multi_Byte_Loader is
  Generic (
    num_of_array_items : in integer
  );
  Port ( 
    clock_100   : in std_logic;
    start_loader : in std_logic;
    
    -- HOOK TO I2C MASTER so it knows when commands should be sent
    I2C_BUSY : in std_logic;
    I2C_DONE : in std_logic;
    I2C_NACK : in std_logic;
    
    -- HOOK TO I2C MASTER this is the data going in.
    I2C_addr    : out std_logic_vector(7 downto 0);
    I2C_reg_addr    : out std_logic_vector(7 downto 0);
    
    data_write_0 : out std_logic_vector(31 downto 0);
    data_write_1 : out std_logic_vector(31 downto 0);
    data_write_2 : out std_logic_vector(31 downto 0);
    data_write_3 : out std_logic_vector(31 downto 0);
    
    num_of_bytes : out std_logic_vector(4 downto 0);
    I2C_Start_Command : out std_logic;
	I2C_Read_Result_Index : out integer;
    
    -- CAN BE LEFT OPEN
    I2C_Loader_finished         : out std_logic;
    I2C_Loader_busy             : out std_logic;
    I2C_Loader_completed_once   : out std_logic := '0'
  );
end I2C_Multi_Byte_Loader;

architecture Behavioral of I2C_Multi_Byte_Loader is
    
	constant DEVICE_ADDR : std_logic_vector(7 downto 0) := x"76";
    constant DEVICE_WRITE_ADDR : std_logic_vector(7 downto 0) := DEVICE_ADDR(6 downto 0) & '0'; --0xEC
    constant DEVICE_READ_ADDR : std_logic_vector(7 downto 0):= DEVICE_ADDR(6 downto 0) & '1'; --0xED

    type LOADER_record is record
        i2c_reg_addr    : std_logic_vector(7 downto 0);
        byte_count      : std_logic_vector(4 downto 0);
        data_write      : std_logic_vector(7 downto 0); --always writes first, then check if we want to read.
        do_write        : std_logic;
        do_read         : std_logic;
        result_index    : integer;
        only_16_bits    : std_logic;
    end record LOADER_record;
    
    type Loader_Array is array (0 to num_of_array_items - 1) of LOADER_record;
    
   signal I2C_CMDs : Loader_Array := (

        ------------------------------------------------------------------
        -- 0: READ chip ID
        -- BMP280 should return 0x58
        -- BME280 should return 0x60
        ------------------------------------------------------------------
        0 => (
            i2c_reg_addr => x"D0",
            byte_count   => "00001",
            data_write   => x"00",
            do_write     => '0',
            do_read      => '1',
            result_index => 0,
            only_16_bits => '1'
        ),
    
        ------------------------------------------------------------------
        -- 1: WRITE ctrl_meas
        -- register 0xF4 <= 0x27
        ------------------------------------------------------------------
        1 => (
            i2c_reg_addr => x"F4",
            byte_count   => "00001",
            data_write   => x"27",
            do_write     => '1',
            do_read      => '0',
            result_index => 1,
            only_16_bits => '1'
        ),
    
        ------------------------------------------------------------------
        -- 2: READ BACK ctrl_meas
        -- Should return 0x27
        ------------------------------------------------------------------
        2 => (
            i2c_reg_addr => x"F4",
            byte_count   => "00001",
            data_write   => x"00",
            do_write     => '0',
            do_read      => '1',
            result_index => 2,
            only_16_bits => '1'
        ),
    
        ------------------------------------------------------------------
        -- 3: WRITE config
        -- register 0xF5 <= 0xA0
        ------------------------------------------------------------------
        3 => (
            i2c_reg_addr => x"F5",
            byte_count   => "00001",
            data_write   => x"A0",
            do_write     => '1',
            do_read      => '0',
            result_index => 3,
            only_16_bits => '1'
        ),
    
        ------------------------------------------------------------------
        -- 4: READ BACK config
        -- Should return 0xA0
        ------------------------------------------------------------------
        4 => (
            i2c_reg_addr => x"F5",
            byte_count   => "00001",
            data_write   => x"00",
            do_write     => '0',
            do_read      => '1',
            result_index => 4,
            only_16_bits => '1'
        ),
    
        ------------------------------------------------------------------
        -- 5: READ temperature MSB
        -- Dynamic value, so don't expect one particular number
        ------------------------------------------------------------------
        5 => (
            i2c_reg_addr => x"FA",
            byte_count   => "00001",
            data_write   => x"00",
            do_write     => '0',
            do_read      => '1',
            result_index => 5,
            only_16_bits => '1'
        ),
		
		------------------------------------------------------------------
        -- 6: WRITE AND READ REG1
        -- Dynamic value, so don't expect one particular number
        ------------------------------------------------------------------
        6 => (
            i2c_reg_addr => x"F5",
            byte_count   => "00001",
            data_write   => x"99",
            do_write     => '1',
            do_read      => '1',
            result_index => 6,
            only_16_bits => '1'
        ),
		------------------------------------------------------------------
        -- 7: WRITE AND READ REG2
        -- Dynamic value, so don't expect one particular number
        ------------------------------------------------------------------
        7 => (
            i2c_reg_addr => x"F4",
            byte_count   => "00001",
            data_write   => x"69",
            do_write     => '1',
            do_read      => '1',
            result_index => 7,
            only_16_bits => '1'
        ),
		------------------------------------------------------------------
        -- 8: WRITE AND READ REG3
        -- THIS DOES NOT EXIST SO SHOULD EXPECT 2 NACKS HERE
        ------------------------------------------------------------------
        8 => (
            i2c_reg_addr => x"50",
            byte_count   => "00001",
            data_write   => x"69",
            do_write     => '1',
            do_read      => '1',
            result_index => 8,
            only_16_bits => '1'
        ),
		------------------------------------------------------------------
        -- 9: RESET VALUE
        -- RESETS CHIP - EMPTY WRITTEN VALUES
        ------------------------------------------------------------------
        9 => (
            i2c_reg_addr => x"E0",
            byte_count   => "00001",
            data_write   => x"B6",
            do_write     => '1',
            do_read      => '0',
            result_index => 9,
            only_16_bits => '1'
        ),
		------------------------------------------------------------------
        -- 10: READ REG1
        -- SHOULD BE EMPTY/DIFFERENT AFTER RESET
        ------------------------------------------------------------------
        10 => (
            i2c_reg_addr => x"F5",
            byte_count   => "00001",
            data_write   => x"99",
            do_write     => '0',
            do_read      => '1',
            result_index => 10,
            only_16_bits => '1'
        ),
		------------------------------------------------------------------
        -- 11: READ REG2
        -- SHOULD BE EMPTY/DIFFERENT AFTER RESET
        ------------------------------------------------------------------
        11 => (
            i2c_reg_addr => x"F4",
            byte_count   => "00001",
            data_write   => x"69",
            do_write     => '0',
            do_read      => '1',
            result_index => 11,
            only_16_bits => '1'
        )
    );
        
    signal Loader_index : integer range 0 to I2C_CMDs'high := 0;
    
    type state_type is (
        S_IDLE,
        S_LOAD_COMMAND,
        S_SEND_WRITE,
        S_WAIT_WRITE,
        S_SEND_READ,
        S_WAIT_READ,
        S_NEXT_COMMAND,
        S_FINISHED
    );
    
    signal state : state_type := S_IDLE;
    signal s_loader_busy : std_logic;
    
begin

process(clock_100)
begin
	if rising_edge(clock_100) then
		I2C_Start_Command <= '0';
		
		case state is
		
		----------------------------------------------		
		when S_IDLE =>
			I2C_addr <= DEVICE_WRITE_ADDR;
			I2C_reg_addr <= x"00";
			
			data_write_0 <= (others => '0');
			data_write_1 <= (others => '0');
			data_write_2 <= (others => '0');
			data_write_3 <= (others => '0');
			
			num_of_bytes <= (others => '0');
			s_loader_busy <= '0';
			
			I2C_Loader_finished <= '0';
			Loader_index <= 0;
			
			if start_loader = '1' and I2C_BUSY = '0' then
				state <= S_LOAD_COMMAND;
			end if;
		----------------------------------------------
		when S_LOAD_COMMAND =>
			I2C_reg_addr <= I2C_CMDs(Loader_index).I2C_reg_addr;
			data_write_0 <= (31 downto 8 => '0') & I2C_CMDs(Loader_index).data_write;
			num_of_bytes <= I2C_CMDs(Loader_index).byte_count;
			s_loader_busy <= '1';
			
			if I2C_CMDs(Loader_index).do_write = '1' then
				state <= S_SEND_WRITE;
			elsif I2C_CMDs(Loader_index).do_read = '1' then
				state <= S_SEND_READ;
			else
				state <= S_NEXT_COMMAND;
			end if;
			
		----------------------------------------------
		when S_SEND_WRITE =>
			if Loader_index = 8 then
				I2C_addr <= x"50";
			else
				I2C_addr <= DEVICE_WRITE_ADDR;
			end if;
			
			I2C_reg_addr <= I2C_CMDs(Loader_index).I2C_reg_addr;
			data_write_0 <= (31 downto 8 => '0') & I2C_CMDs(Loader_index).data_write;
			num_of_bytes <= I2C_CMDs(Loader_index).byte_count;
			I2C_Start_Command <= '1';
			state <= S_WAIT_WRITE;
		----------------------------------------------
		when S_WAIT_WRITE =>
			if I2C_DONE = '1' then
				if I2C_NACK = '1' then
					state <= S_NEXT_COMMAND;
				elsif I2C_CMDs(Loader_index).do_read = '1' then
					state <= S_SEND_READ;
				else
					state <= S_NEXT_COMMAND;
				end if;
			end if;
		----------------------------------------------
		when S_SEND_READ =>
			if Loader_index = 8 then
				I2C_addr <= x"50";
			else
				I2C_addr <= DEVICE_READ_ADDR;
			end if;
			I2C_reg_addr <= I2C_CMDs(Loader_index).I2C_reg_addr;
			data_write_0 <= (others => '0');
			num_of_bytes <= I2C_CMDs(Loader_index).byte_count;
			I2C_Start_Command <= '1';
			I2C_Read_Result_Index <= I2C_CMDs(Loader_index).result_index;
			state <= S_WAIT_READ;
		----------------------------------------------
		when S_WAIT_READ =>
			if I2C_DONE = '1' or I2C_NACK = '1' then
				state <= S_NEXT_COMMAND;
			end if;
		----------------------------------------------
		when S_NEXT_COMMAND =>
			if Loader_index = I2C_CMDs'high then
				state <= S_FINISHED;
			else
				state <=  S_LOAD_COMMAND;
				Loader_index <= Loader_index + 1;
			end if;
		----------------------------------------------
		when S_FINISHED =>
			I2C_Loader_finished <= '1';
			I2C_Loader_completed_once <= '1';
			
			if start_loader = '0' then
				state <= S_IDLE;
			end if;
		end case;
	end if;

end process;

end Behavioral;
