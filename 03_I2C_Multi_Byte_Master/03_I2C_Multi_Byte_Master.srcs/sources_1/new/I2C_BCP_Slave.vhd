library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library unisim;
use unisim.vcomponents.all;


-- HOW READ WORKS (address ends in '1'): 
-- Master send -> I2c_address(W) always first->
-- Slave ack if device is correct
-- Master send -> register_address - the address we want to read from is 'activated'.
-- Slave ack if REG addr is correct
-- Master send -> restart condition (drop high to low without a stop)
-- Master send -> I2c_address(R)
-- Slave ack if device is correct
-- Slave sends data
-- master sends ACK if we want more slave data, or NACK when done>

-- HOW WRITE WORKS (address ends in '0'): 
-- Master send -> I2c_address(W) 
-- Slave ack if device is correct
-- Master send -> register_address - the address we want to write
-- Slave ack if REG addr is correct
-- Master send -> Data
-- Slave ack if Bytes recieved



entity I2C_BCP_Slave is
    Port (
        clock_100: in std_logic;   
        SCL: in std_logic; --100Khz Clock
        SDA : inout std_logic; 
        Reset : in std_logic --if reset is active then make it go to idle state again and clear registers.

    );
end I2C_BCP_Slave;

architecture Behavioral of I2C_BCP_Slave is

    constant C_DEVICE_ADDRESS : std_logic_vector(6 downto 0) := "1110110";
	
	--CLOCK GENERATION
    constant clock_max_count : integer := 10_000;
    signal clock_counter : integer range 0 to clock_max_count := 0;
    signal clock_enable : std_logic := '0';


    signal I2C_address_register : std_logic_vector(7 downto 0);
    signal address_register : std_logic_vector(7 downto 0);
    signal data_out : std_logic_vector(7 downto 0);
    signal data_out_full : std_logic_vector(7 downto 0);

    signal bit_counter : integer range 0 to 9 := 0;
	signal temp_addr_shiftreg : std_logic_vector(7 downto 0) := (others => '0');

    --SCL edges.
    signal SCL_previous : std_logic := '0';
    signal SCL_falling : std_logic := '0';
    signal SCL_rising : std_logic := '1';
    signal transaction_started : std_logic := '0'; --used for repeated start tracking.

    --SDA edges.
    signal SDA_previous : std_logic := '0';
    signal SDA_falling : std_logic := '0';
    signal SDA_rising : std_logic := '0';
	
	--when oe = '0' we(slave) controls the line, when it's '1' we release the line for master.
    signal s_sda_oe : std_logic := '0'; --if output is enabled, then we have control to pull it low, otherwise its Z. 
    signal s_sda_out : std_logic := '1'; -- what we want our slave to ideally represent. this is SDA out, which is IN the IOBUF.
    signal s_sda_in : std_logic; --this is SDA in, which is OUT the IOBUF.

    --data to hold for repeated start;
    signal rs_address_read : std_logic_vector(7 downto 0);
    signal rs_register_read : std_logic_vector(7 downto 0);
    signal rs_data_sent : std_logic := '0';
    signal rs_waiting_to_send : std_logic := '0';

	--READ ONLY REGISTERS SIM
	signal reg_chip_id    : std_logic_vector(7 downto 0) := x"58";
	signal reg_status     : std_logic_vector(7 downto 0) := x"00";
	signal reg_ctrl_meas  : std_logic_vector(7 downto 0) := x"27";
	signal reg_config     : std_logic_vector(7 downto 0) := x"A0";
	signal reg_temp_msb   : std_logic_vector(7 downto 0) := x"7A";
	signal reg_temp_lsb   : std_logic_vector(7 downto 0) := x"35";
	signal reg_press_msb  : std_logic_vector(7 downto 0) := x"64";
	signal reg_press_lsb  : std_logic_vector(7 downto 0) := x"80";
	
	
	--REGISTERS WE CAN WRITE AND READ FROM
	signal reg1    : std_logic_vector(7 downto 0) := (others => '0');
	signal reg2    : std_logic_vector(7 downto 0) := (others => '0');

    type state_type is (
        IDLE, 
        START_CONDITION,
        REPEATED_START_CONDITION,
        I2C_ADDRESS, 
        REGISTER_ADDRESS,
        ACCEPT_DATA,
        CONFIGURE_DATA_BYTE_OUT, 
        SEND_BYTE,
        SEND_ACK,
        SEND_NACK,
        NEXT_BYTE,
        READ_BYTE,
        TRANS_ACC,
        TRANS_REJ,
        RELEASE_FOR_ACK, --> Used on slave to let master know it accepted commands.
        STOP_CONDITION
    );

    signal state_counter : integer range 0 to 4 := 0; --used to determine what stage we're at.
    signal state : state_type := IDLE;


begin




    SDA_IOBUF_inst: IOBUF
        port map (
            O => s_sda_in,
            I => s_sda_out,
            IO => sda,
            T => s_sda_oe
        );


    I2C_FSM: process(clock_100)
    begin
        if rising_edge(clock_100) then

            if reset = '1' then 
                rs_address_read <= (others => '0');
                rs_register_read <= (others => '0');
                rs_data_sent <= '0';
                rs_waiting_to_send <= '0';
                I2C_address_register <= (others => '0');
                address_register <= (others => '0');
                state <= IDLE;
            elsif SCL = '1' and (SDA = '1' and SDA_previous = '0') then --stop condition
                s_sda_oe <= '1';
                state <= STOP_CONDITION;
            elsif SCL = '1' and transaction_started = '1' and SDA_previous = '1' and s_sda_in = '0' then
                state <= REPEATED_START_CONDITION;
                rs_address_read <= temp_addr_shiftreg(7 downto 1) & '1'; -- only address to be accepted for next one is if it has a '1' for a read condition.
            end if;

            case state is
                when IDLE => 
                    state_counter <= 0;
                    temp_addr_shiftreg <= "00000000";
                    I2C_address_register <= "00000000";
                    bit_counter <= 0;
                    s_sda_oe <= '1';
                    transaction_started <= '0'; --used to track repeated starts.
                    if (SCL = '1' and SDA_previous = '1' and s_sda_in = '0') then
                        state <= START_CONDITION;
                    end if;
                when START_CONDITION =>
                    transaction_started <= '1'; 
                    state <= I2C_ADDRESS;
                when I2C_ADDRESS =>
                    if SCL_rising = '1' and bit_counter < 8 then --start building the address.
                        -- otherwise SDA becomes H and 0 if we take literal values.
                        if s_sda_in = '0' then
                            temp_addr_shiftreg <= temp_addr_shiftreg(6 downto 0) & '0';
                        else
                            temp_addr_shiftreg <= temp_addr_shiftreg(6 downto 0) & '1';
                        end if;
                        bit_counter <= bit_counter + 1;
                    elsif SCL_falling = '1' and bit_counter = 8 then
                        if rs_waiting_to_send = '1' then --we are in a repeated start. (RS_waiting_to_send only happens when state counter = 3).
							if temp_addr_shiftreg(7 downto 1) = I2C_address_register(7 downto 1) then
                                state <= SEND_ACK;
                            else
                                state <= SEND_NACK; 
                            end if;
                        else
							--if device address isnt matched then send rejection.

                            I2C_address_register <= temp_addr_shiftreg;
                            if temp_addr_shiftreg(7 downto 1) = C_DEVICE_ADDRESS then
                                state <= SEND_ACK;
                            else
                                state <= SEND_NACK; -- no match ??? ignore
                            end if;
                        end if;
                    end if;
                when REGISTER_ADDRESS =>
                    if SCL_rising = '1' and bit_counter < 8 then
                        -- used to make sure 'H' or '1' gets treated as a '1'.
                        if s_sda_in = '0' then
                            temp_addr_shiftreg <= temp_addr_shiftreg(6 downto 0) & '0';
                        else
                            temp_addr_shiftreg <= temp_addr_shiftreg(6 downto 0) & '1';
                        end if;

                        bit_counter <= bit_counter + 1;

                    elsif SCL_falling = '1' and bit_counter = 8 then --by default we should go to write data before a restart condition is met.
                        address_register <= temp_addr_shiftreg;
                        state <= SEND_ACK;
                    elsif SDA_falling = '1' and SCL = '1' then  --unexpected restart condition
                        bit_counter <= 0;
                        state_counter <= 0;
                        state <= I2C_ADDRESS;
                    end if;
                when REPEATED_START_CONDITION =>
                    rs_address_read <= I2C_address_register;
                    rs_register_read <= address_register;
                    rs_waiting_to_send <= '1'; --we are now waiting for the next i2c address to be a read.
                    state_counter <= 3;
					bit_counter <= 0;
                    state <= I2C_ADDRESS;
                when CONFIGURE_DATA_BYTE_OUT =>
                    case address_register is
                        when x"D0" =>
							data_out_full <= reg_chip_id;
							state <= SEND_BYTE;
						when x"F3" =>
							data_out_full <= reg_status;
							state <= SEND_BYTE;
						when x"F4" =>
							data_out_full <= reg_ctrl_meas;
							state <= SEND_BYTE;
						when x"F5" =>
							data_out_full <= reg_config;
							state <= SEND_BYTE;
						when x"F7" =>
							data_out_full <= reg_press_msb;
							state <= SEND_BYTE;
						when x"F8" =>
							data_out_full <= reg_press_lsb;
							state <= SEND_BYTE;
						when x"FA" =>
							data_out_full <= reg_temp_msb;	
							state <= SEND_BYTE;
						when x"FB" =>
							data_out_full <= reg_temp_lsb;
							state <= SEND_BYTE;
						when x"01" => 
							data_out_full <= reg1;
							state <= SEND_BYTE;
					    when x"02" => 
							data_out_full <= reg2;
							state <= SEND_BYTE;
						when others =>
							data_out_full <= x"00";
							state <= SEND_NACK;
                    end case;
                    bit_counter <= 0;
                    rs_waiting_to_send <= '0'; --resets since we completed the RS promise whether data is sent or not.
                when SEND_BYTE =>
                    -- Only change SDA while SCL is LOW
                    s_sda_oe <= '0';
                    if bit_counter = 0 then
                        data_out <= data_out_full;
                    end if;

                    if SCL_falling = '1' then --line up data on falling edges.

                        -- Shift left for next bit
                        data_out <= data_out(6 downto 0) & '0';

                        -- Count bits
                        if bit_counter = 7 then
                            bit_counter <= 0;
                            state <= RELEASE_FOR_ACK;  -- next phase
                        else
                            bit_counter <= bit_counter + 1;
                        end if;

                    -- UNSURE ABOUT BELOW
                    elsif SDA_falling = '1' and SCL = '1' then  --expected restart condition
                        bit_counter <= 0;
                        state_counter <= 1;
                        state <= I2C_ADDRESS;
                    end if;

                    -- Send MSB first 
                    -- Needs to be outside falling edge otherwise first bit isn't ready.
                    if data_out(7) = '0' then
                        s_sda_out <= '0';
                    else
                        s_sda_out <= '1';
                    end if;

                when ACCEPT_DATA => --recieving byte for master and we choose to store it.
                    state_counter <= 2;
					
					-- COME BACK AND EDIT THIS PART TO MAKE SURE IT WORKS DEV.
					 if SCL_rising = '1' and bit_counter < 8 then
                         -- otherwise SDA becomes H and 0 if we take literal values.
                         if s_sda_in = '0' then
                             temp_addr_shiftreg <= temp_addr_shiftreg(6 downto 0) & '0';
                         else
                             temp_addr_shiftreg <= temp_addr_shiftreg(6 downto 0) & '1';
                         end if;

                         bit_counter <= bit_counter + 1;

                     elsif SCL_falling = '1' and bit_counter = 8 then --by default we should go to write data before a restart condition is met.
                         address_register <= temp_addr_shiftreg;
                         state <= SEND_ACK;

						 case address_register is
							 when x"01" => reg1 <= temp_addr_shiftreg; 
							 when x"02" => reg2 <= temp_addr_shiftreg; 
							 when x"F4" => reg_ctrl_meas <= temp_addr_shiftreg; 
							 when x"F5" => reg_config  <= temp_addr_shiftreg; 
							 when others => data_out_full <= (others => '0'); state <= SEND_NACK;
						 end case;

                     elsif SDA_falling = '1' and SCL = '1' then  --unexpected restart condition
                         bit_counter <= 0;
                         state_counter <= 0;
                         state <= I2C_ADDRESS;
                     end if;

                when RELEASE_FOR_ACK =>
                    s_sda_oe <= '1';  -- release line

                    if SCL_rising = '1' then
                        -- master is sending ACK/NACK here

                        if SDA = '0' then
							-- master NACK stop transmission
                            state <= TRANS_ACC;
                        else
                            -- master ACK  continue
                            state <= TRANS_REJ; 
                        end if;
                    end if;

                when TRANS_ACC => --dummy states to know if all good or not.
                    state <= IDLE;
                when TRANS_REJ =>
                    state <= IDLE;
                when SEND_ACK =>
                    s_sda_oe <= '0';
                    s_sda_out <= '0';
                    bit_counter <= 0;
                    if state_counter = 0 and SCL_falling = '1' then
                        state_counter <= 1;
                        state <= REGISTER_ADDRESS;
                        s_sda_oe <= '1';
                        temp_addr_shiftreg <= (others => '0');
                    elsif state_counter = 1 and SCL_falling = '1' then
                        state_counter <= 2;
                        state <= ACCEPT_DATA;
                        s_sda_oe <= '1';        --release line to allow for restart condition
                        temp_addr_shiftreg <= (others => '0');
						
					--MAYBE GET RID OF THIS
					-- elsif state_counter = 2 and SCL_falling = '1' then
                        -- state_counter <= 0;
                        -- state <= IDLE; --we should be done now with the write
                        -- s_sda_oe <= '1';        --release line to allow for restart condition
                        -- temp_addr_shiftreg <= (others => '0');
						
                    elsif state_counter = 3 and SCL_falling = '1' then --happens after the repeated start read address being correct.
                        state_counter <= 4;
                        state <= CONFIGURE_DATA_BYTE_OUT;

                    elsif SCL_falling = '1' then --next falling edge we change state when its safe.
                        state <= IDLE;
                    end if;
                when SEND_NACK =>
                    s_sda_oe <= '0'; --taking control of the line, and not setting it to 0 should guarantee its high for a NACK.
                    s_sda_out <= '1';
                    if SCL_falling = '1' then
                        state <= IDLE;
                    end if;
                when STOP_CONDITION =>
                    s_sda_oe <= '0';
                    state <= IDLE;
                when others =>
                    s_sda_oe <= '0';
                    state <= IDLE;
            end case;
        end if;
    end process;

    SCL_Edge: process(clock_100)
    begin
        if rising_edge(clock_100) then
            SCL_previous <= SCL;

            if (SCL = '0' and SCL_previous = '1') then
                SCL_falling <= '1';
            else
                SCL_falling <= '0';
            end if;

            if (SCL = '1' and SCL_previous = '0') then
                SCL_rising <= '1';
            else
                SCL_rising <= '0';
            end if;


        end if;
    end process;

    SDA_Edge: process(clock_100)
    begin
        if rising_edge(clock_100) then
            SDA_previous <= s_sda_in;

            if (SDA = '0' and SDA_previous = '1') then
                SDA_falling <= '1';
            else
                SDA_falling <= '0';
            end if;

            if (SDA = '1' and SDA_previous = '0') then
                SDA_rising <= '1';
            else
                SDA_rising <= '0';
            end if;
        end if;
    end process;

end Behavioral;