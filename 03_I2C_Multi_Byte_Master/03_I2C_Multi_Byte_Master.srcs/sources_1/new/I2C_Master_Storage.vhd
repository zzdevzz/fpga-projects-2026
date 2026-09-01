library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

--ANYTHING VALID ON DATA_REG begins with '0',  anything from NACK has a '1'

entity I2C_Master_Storage is
	generic (
		I2C_number_of_arrays: integer := 10
		);
    port (
        clk              : in std_logic;
		reset			 : in std_logic;
        result_index : in integer range 0 to I2C_number_of_arrays - 1;
        I2C_read_ready : in std_logic;
		I2C_Reg_addr	: in std_logic_vector(7 downto 0);
		I2C_NACK	: in std_logic;
		Data_Read_0	: in std_logic_vector(31 downto 0);
		I2C_All_Data_Ready: out std_logic
    );
end entity;

architecture rtl of I2C_Master_Storage is
    
    signal s_I2C_All_Data_Ready: std_logic := '0';
	signal s_I2C_NACK_COUNT : integer range 0 to I2C_number_of_arrays - 1;
	
	signal s_result_index : integer range 0 to I2C_number_of_arrays - 1;
    
    type result_array_t is
        array (0 to I2C_number_of_arrays - 1) of std_logic_vector(16 downto 0);

    signal results : result_array_t :=
        (others => (others => '0'));
		
	--USED FOR ILA DEBUGGING SIGNALS
    attribute mark_debug : string;
	attribute mark_debug of results : signal is "true";
	attribute mark_debug of s_I2C_All_Data_Ready : signal is "true";
	attribute mark_debug of s_I2C_NACK_COUNT : signal is "true";
	attribute mark_debug of s_result_index : signal is "true";
	
begin

    process(clk)
    begin
        if rising_edge(clk) then
			if reset = '1' then

				results <= (others => (others => '0'));
				s_I2C_All_Data_Ready <= '0';
				s_I2C_NACK_COUNT <= 0;
			elsif I2C_NACK = '1' then
				s_I2C_NACK_COUNT <= s_I2C_NACK_COUNT + 1;
				results(result_index) <= '1' & I2C_Reg_addr & x"00";
			elsif I2C_read_ready = '1' then

				results(result_index) <= '0' & I2C_Reg_addr & Data_Read_0(7 downto 0);
				
				if result_index = I2C_number_of_arrays - 1 then
					s_I2C_All_Data_Ready <= '1';
				end if;
			end if;
        end if;
    end process;
    
    I2C_All_Data_Ready <= s_I2C_All_Data_Ready;
	S_result_index <= result_index;
end architecture;