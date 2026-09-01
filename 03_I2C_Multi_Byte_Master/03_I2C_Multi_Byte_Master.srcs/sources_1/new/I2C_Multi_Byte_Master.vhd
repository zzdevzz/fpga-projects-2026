library IEEE;
library unisim;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use unisim.vcomponents.all;

entity I2C_Multi_Byte_Master is
  Port ( 
    clock_100 : in std_logic;
    reset: in std_logic;
    
    I2C_start : in std_logic;
    I2C_addr: in std_logic_vector(7 downto 0);
    I2C_reg_addr: in std_logic_vector(7 downto 0);
    
    byte_count  : in std_logic_vector(4 downto 0);
    
    data_write_0: in std_logic_vector(31 downto 0);
    data_write_1: in std_logic_vector(31 downto 0);
    data_write_2: in std_logic_vector(31 downto 0);
    data_write_3: in std_logic_vector(31 downto 0);
    
    data_read_0: out std_logic_vector(31 downto 0);
    data_read_1: out std_logic_vector(31 downto 0);
    data_read_2: out std_logic_vector(31 downto 0);
    data_read_3: out std_logic_vector(31 downto 0);
    
    --status
    I2C_Busy: out std_logic;
    I2C_Done: out std_logic;
    I2C_NACK: out std_logic;
    I2C_read_ready: out std_logic;
    state_debug: out std_logic_vector(3 downto 0);
    
    --I2C Pins
    SCL: out std_logic;
    SDA_IN: in std_logic;
    SDA_OUT: out std_logic;
    SDA_OE: out std_logic

  );
end I2C_Multi_Byte_Master;

architecture Behavioral of I2C_Multi_Byte_Master is

    
   --CLOCK GENERATION
   constant clock_max_count : integer := 499; --value used here for 100Khz clock
   signal clock_counter : integer range 0 to clock_max_count := 0;
   signal clock_enable : std_logic := '0';
   signal SCL_OUT : std_logic := '1';
   
   -- CLOCK EDGES & TIMING
   signal SCL_Prev : std_logic := '1';
   signal SCL_Falling_Edge : std_logic := '0';
   signal SCL_Rising_Edge : std_logic := '0';
   signal SCL_Data_Sample: std_logic := '0';
   
   -- SDA LINES
   signal s_sda_oe : std_logic := '1';
   signal s_sda_out : std_logic := '1';
   
   -- DATAS SHIFT IN & OUT AND TEMP REGISTERS
   signal data_counter : integer range 0 to 9 := 0;
   signal s_max_data_bytes : integer := 0;
   signal s_current_byte : integer range 0 to 16 := 0;
   signal write_data_out: std_logic_vector(7 downto 0);
   signal write_data_out_full : std_logic_vector(7 downto 0); --used for debugging
   signal read_data_in: std_logic_vector(7 downto 0);
   signal read_data_in_full : std_logic_vector(7 downto 0); --used for debugging
   
   signal s_data_register_hold_in : std_logic_vector(127 downto 0) := (others => '0'); --Data coming IN from Interface, OUT to I2C
   signal s_data_register_hold_out : std_logic_vector(127 downto 0) := (others => '0'); --Data coming IN from Interface, OUT to I2C
   
   signal s_data_read_0 : std_logic_vector(31 downto 0) := (others => '0');
   signal s_data_read_1 : std_logic_vector(31 downto 0) := (others => '0');
   signal s_data_read_2 : std_logic_vector(31 downto 0) := (others => '0');
   signal s_data_read_3 : std_logic_vector(31 downto 0) := (others => '0');
   
   signal s_read_enable : std_logic := '0';
   signal s_read_ready: std_logic := '0'; -- pulse high when data is ready to be read.
   
   -- I2C Status monitoring
   signal s_busy : std_logic;
   signal s_i2c_nack : std_logic := '0';
   signal s_done : std_logic := '0';
   
   -- Used for  cooldown period after a stop transaction to give SCL and SDA to settle
   constant bus_free_max_count : integer := 3000;
   signal bus_free_counter: integer range 0 to (bus_free_max_count - 1) := 0;
   
   signal s_state_debug : std_logic_vector(3 downto 0); --used for debugging in ILA
     
   type state_type is (
        S_IDLE, --0
        S_START, -- 1 
        S_REPEATED_START, --2
        S_I2C_ADDRESS, --3
        S_REGISTER_ADDRESS, --4
        S_WRITE_DATA, --5 --USED TO WRITE OVER REGISTERS
        S_SHIFT_DATA_IN, --6 --USED TO STORE INCOMING DATA
        S_SHIFT_DATA_OUT, --7 --USED TO SEND DATA OUT TO SLAVE
        S_SEND_ACK, --8
        S_SEND_NACK, --9
        S_ASSIGN_DATA, --10
        S_WAIT_ACK, --11
        S_WAIT_CYCLE_END, --12
        S_STOP_CONDITION --13
   );
   
   signal state : state_type := S_IDLE;
   signal state_counter : integer range 0 to 4 := 0; --used to determine what state stage we're at in I2C phase.
   
   --USED FOR ILA DEBUGGING SIGNALS
   attribute mark_debug : string;
   
   --DEBUG SDA
   attribute mark_debug of SCL_OUT : signal is "true";
   attribute mark_debug of SDA_IN : signal is "true";
   attribute mark_debug of s_sda_out : signal is "true";
   attribute mark_debug of s_sda_oe : signal is "true";
   
   --DEBUG DATA_TRANSACTION
   -- attribute mark_debug of I2C_addr : signal is "true";
   -- attribute mark_debug of I2C_reg_addr : signal is "true";
   -- attribute mark_debug of I2C_start : signal is "true";
   -- attribute mark_debug of byte_count : signal is "true";
   
--   attribute mark_debug of s_data_read_0 : signal is "true";
--   attribute mark_debug of s_data_read_1 : signal is "true";
   attribute mark_debug of s_read_ready : signal is "true";
   
      --DEBUG ADDITIONAL INFO
   attribute mark_debug of S_BUSY : signal is "true";
   attribute mark_debug of s_i2c_nack : signal is "true";
   -- attribute mark_debug of data_counter : signal is "true";
   attribute mark_debug of state : signal is "true";
   attribute mark_debug of bus_free_counter : signal is "true";
   
   

begin

    I2C_Clock : process(clock_100)
    begin
        if rising_edge(clock_100) then
            if clock_enable = '1' then
                --USED to TOGGLE CLOCK based on clock counter
                if clock_counter < clock_max_count then
                    clock_counter <= clock_counter + 1;
                else
                    SCL_OUT <= not SCL_OUT;
                    clock_counter <= 0;
                end if;
                
                --GETS MID POINT OF SCL when high to sample data at best time
                if (clock_counter = clock_max_count / 2) and SCL_OUT = '1' then
                    SCL_DATA_Sample <= '1';
                else
                    SCL_DATA_Sample <= '0';
                end if;
            else
                SCL_OUT <= '1';
                clock_counter <= 0;
            end if;     
        end if;
    end process;
    
    I2C_Edges : process(clock_100)
    begin
        if rising_edge(clock_100) then
            SCL_Prev <= SCL_OUT;
            if SCL_Prev = '0' and SCL_OUT = '1' then
                SCL_Rising_Edge <= '1';
            elsif SCL_Prev = '1' and SCL_OUT = '0' then
                SCL_Falling_Edge <= '1';
            else
                SCL_Falling_Edge <= '0';
                SCL_Rising_Edge <= '0';
            end if;
        end if;
    end process;
    
    I2C_State_Machine: process(clock_100)
    begin
        if rising_edge(clock_100) then
            if reset = '1' then
                s_busy <= '0';
                clock_enable <= '0';
                state <= S_IDLE;
            else
                case state is
                    when S_IDLE =>
						bus_free_counter <= 0;
                        s_read_ready <= '0';
                        s_max_data_bytes <= 0;
                        s_current_byte <= 0;
                        s_sda_out <= '1';
                        s_sda_oe <= '1';
                        s_busy <= '0';
                        clock_enable <= '0';
                        s_done <= '0';
                        state_counter <= 0;
                        s_i2c_nack <= '0';
                        s_read_enable <= '0';
                        
                        s_data_register_hold_in <= (others => '0');
                        s_data_register_hold_out <= (others => '0');
                        
                        s_data_read_0 <= (others => '0');
                        s_data_read_1 <= (others => '0');
                        s_data_read_2 <= (others => '0');
                        s_data_read_3 <= (others => '0');
                        
                        if I2C_start = '1' then
                            s_busy <= '1';
                            clock_enable <= '1';
                            state <= S_START;
                        end if;
                        
                    when S_START =>
                        if SCL_OUT = '1' then --drop SDA low while SCL high
                            s_sda_out <= '0';
                            s_sda_oe <= '0';
                            state <= S_I2C_ADDRESS;
                            
                            --Making sure data bytes stayes in range
                            if unsigned(byte_count) > 16 then
                                s_max_data_bytes <= 16;
                            elsif unsigned(byte_count) = 0 then
                                s_max_data_bytes <= 1; --this needs to be 1 minimum otherwise error
                            else
                                s_max_data_bytes <= to_integer(unsigned(byte_count));
                            end if;
                            
                            --assign data
                            s_data_register_hold_in <= data_write_3 & data_write_2 & data_write_1 & data_write_0;
                        elsif s_busy = '0' then
                            state <= S_IDLE;
                        end if;
                        
                      when S_I2C_ADDRESS =>
                        
                        if state_counter = 3 or state_counter = 4 then
                            write_data_out_full <= I2C_addr;
                            write_data_out <= I2C_addr;
                            state_counter <= 4;
                        else
                            state_counter <= 0; --no matter if a read/write the first step is always a write, ending in 0.
                            write_data_out_full <= I2C_addr(7 downto 1) & '0';
                            write_data_out <= I2C_addr(7 downto 1) & '0';
                            
                            if I2C_addr(0) = '1' then
                                s_read_enable <= '1';
                            else
                                s_read_enable <= '0';
                            end if;
                        end if;
                        
                        if SCL_Falling_Edge = '1' then --only transition on 1st falling edge  to avoid first bit in line being skipped
                            state <= S_SHIFT_DATA_OUT;
                        end if;
                        
                    when S_SHIFT_DATA_OUT =>
                        if SCL_Falling_Edge = '1' and data_counter < 7 then
                            data_counter <= data_counter + 1;
                            s_sda_out <= write_data_out(7);
                            write_data_out <= write_data_out(6 downto 0) & '0'; --shift left for next bit.
                        elsif SCL_Falling_edge = '1' and data_counter = 7 then
                            data_counter <= 0;
                            state <= S_WAIT_ACK;
                            write_data_out <= write_data_out(6 downto 0) & '0'; --shift left for next bit
                        end if;  
                        
                        if write_data_out(7) = '1' then
                            s_sda_out <= '1';
                            s_sda_oe <= '1'; --release line, so pulled to high Z / 1 by pull up
                        else
                            s_sda_oe <= '0'; --gives us control of sda line again
                            s_sda_out <= '0'; --pull low
                        end if;
                    when S_WAIT_ACK =>
                        s_sda_oe <= '1'; --release line so slave has control
                        s_sda_out <= '0'; --not needed just helpful in sim for seeing effect
                        if SCL_rising_edge = '1' then
                            if sda_in = '0' then
                                if state_counter = 0 then
                                    state <= S_REGISTER_ADDRESS;
                                elsif state_counter = 1 then
                                    state <= S_WRITE_DATA;
                                elsif state_counter = 2 then
                                    if s_max_data_bytes = 1 then
                                        s_current_byte <= s_current_byte + 1;
                                        state <= S_WAIT_CYCLE_END; --done with the first byte immediately.
                                    elsif s_current_byte < (s_max_data_bytes - 1) then
                                        s_current_byte <= s_current_byte + 1;
                                        state <= S_WRITE_DATA; --tells the slave we want more bytes
                                    else
                                        state <= S_WAIT_CYCLE_END;
                                    end if;
                                elsif state_counter = 3 then --used for when a repeated start is expected (on a Read command)
                                    state <= S_WAIT_CYCLE_END;
                                elsif state_counter = 4 then --this state we are in a successful repeated start, this is when we change to take data in from the read phase
                                    state <= S_SHIFT_DATA_IN;
                                    data_counter <= 0;
                                elsif state_counter = 5 then
                                    state <= S_STOP_CONDITION;
                                    s_done <= '1';
                                end if;
                            else
                                state <= S_STOP_CONDITION;
                                s_i2c_nack <= '1';
                            end if;
                        end if;
                    when S_REGISTER_ADDRESS => -- SDA low while SCL high to repeated start
                        write_data_out_full <= I2C_reg_addr;
                        write_data_out <= I2C_reg_addr;
                        
                        if SCL_Data_Sample = '1' then
                            s_sda_oe <= '0';
                            s_sda_out <= '0';
                        end if;
                        
                        if SCL_Falling_Edge = '1' then --only transition on first falling edge to avoid first bit skip
                            state <= S_SHIFT_DATA_OUT;
                            if s_read_enable = '1' then
                                state_counter <= 3; -- used to say we're in a repeated start next and expect data
                            else 
                                state_counter <= 1; -- used to say we're in a write phase still and send data next
                            end if;
                        end if;
                    when S_WRITE_DATA =>
                        write_data_out_full <= s_data_register_hold_in(
                            (s_current_byte * 8) + 7 downto (s_current_byte * 8)
                        );
                        
                         write_data_out <= s_data_register_hold_in(
                            (s_current_byte * 8) + 7 downto (s_current_byte * 8)
                        );
                        
                        if SCL_Falling_Edge = '1' then --only transition on first falling edge to avoid first bit skipping
                            state_counter <= 2;
                            state <= S_SHIFT_DATA_OUT;
                        end if;
                     when S_SHIFT_DATA_IN =>
                        s_sda_oe <= '1'; --release lie
                        s_sda_out <= '1'; --just used in sim
                        
                        if SCL_Rising_Edge = '1' and data_counter < 7 then
                            data_counter <= data_counter + 1;
                            read_data_in <= read_data_in(6 downto 0) & sda_in; --shift left for next bit.
                        elsif SCL_Rising_Edge = '1' and data_counter = 7 then
                            data_counter <= 0;
                             read_data_in <= read_data_in(6 downto 0) & sda_in; --shift left for next bit.
                             read_data_in_full <= read_data_in(6 downto 0) & sda_in; --shift left for next bit.
                             
                             s_data_register_hold_out(
                                ((s_current_byte) * 8) + 7 downto ((s_current_byte) * 8)
                             ) <= read_data_in(6 downto 0) & sda_in;
                             
                             if s_current_byte < (s_max_data_bytes - 1) then
                                state <= S_SEND_ACK;
                                s_current_byte <= s_current_byte + 1;
                             else
                                state <= S_ASSIGN_DATA;
                             end if;
                        end if;   
                    when S_ASSIGN_DATA =>
                        state <= S_SEND_NACK;
                        s_read_ready <= '1';
                        s_data_read_0 <= s_data_register_hold_out(31 downto 0); 
                        s_data_read_1 <= s_data_register_hold_out(63 downto 32);   
                        s_data_read_2 <= s_data_register_hold_out(95 downto 64);   
                        s_data_read_3 <= s_data_register_hold_out(127 downto 96);   
                          
                    when S_REPEATED_START =>

                        if SCL_Falling_Edge = '1' then --push it high before it goes low
                            clock_enable <= '1';
                            s_sda_out <= '1';
                            s_sda_oe <= '0';
                        end if;
                        
                        if SCL_Rising_Edge = '1' then -- DROP SDA LOW whilst SCL is high
                            s_sda_out <= '0';
                            s_sda_oe <= '0';
                            state_counter <= 3;
                            state <= S_I2C_ADDRESS;
                        end if;
                   

                    when S_SEND_ACK =>
                        if SCL_Falling_Edge = '1' then
                            s_sda_oe <= '0'; --take control of line
                            s_sda_out <= '0'; --ideally represent what we want
                        end if;
                        
                        if SCL_Rising_Edge = '1' then
                            if state_counter = 4 then --occurs after a repeated start and we need to handle multiple bytes
                                state <= S_SHIFT_DATA_IN;
                            else
                                state <= S_IDLE;
                            end if;
                        end if;
                    when S_SEND_NACK =>
                        s_read_ready <= '0';
                        if SCL_Falling_Edge = '1' then
                            s_sda_oe <= '1'; --line let go
                            s_sda_out <= '1'; --ideally what it wants to represent
                        end if;
                        
                        if SCL_Rising_Edge = '1' then
                            state <= S_STOP_CONDITION;
                        end if;
                    
                    when S_WAIT_CYCLE_END => --even when we recieve an ACK/NACK we need to wait for the cycle to end for clean timing
                        if SCL_OUT = '0' then
                            s_sda_oe <= '0';
                            s_sda_out <= '0';
                        end if;
                        
                        if SCL_Rising_Edge = '1' then --this works for a repeated start (first write) / stop(last byte on a read).
                            if s_read_enable = '0' and s_current_byte = s_max_data_bytes then
                                state <= S_STOP_CONDITION;
                            elsif s_read_enable = '1' and s_current_byte = 0 then
                                state <= S_REPEATED_START;
                            end if;
                        
                        elsif SCL_Falling_Edge = '1' then
                            if s_read_enable = '0' then
                                if s_current_byte = (s_max_data_bytes - 1) then
                                    state <= S_ASSIGN_DATA;
                                elsif s_current_byte < s_max_data_bytes then
                                    state <= S_WRITE_DATA;
                                    s_current_byte <= s_current_byte + 1;
                                end if;
                            end if;
                        end if;
                    when S_STOP_CONDITION =>
						s_i2c_nack <= '0';
						
						if SCL_Falling_Edge = '1' then
							s_sda_out <= '0';
							s_sda_oe <= '0'; --make SDA low so we can make it high later.
						elsif SCL_Rising_Edge = '1' then
							s_sda_out <= '1'; --what we ideally want it to represent.
							s_sda_oe <= '1'; --release line giving us our stop.
							clock_enable <= '0';
						end if;
						
                        if SCL_OUT = '1' then
                            
                            if bus_free_counter = bus_free_max_count - 1 then 
                                --cooldown period over
                                state <= S_IDLE;
                                s_done <= '1';
                                bus_free_counter <= 0;
                            else -- still in cooldown period
                                bus_free_counter <= bus_free_counter + 1;
                            end if;
                        else
                            s_sda_out <= '0';
                            s_sda_oe <= '0';
                        end if;
                    when others =>
                        if SCL_Rising_Edge = '1' then --send back S_IDLE on next rising edge
                            state <= S_IDLE;
                        end if;
                    end case;
                end if;
        end if;
    end process;
    
    State_debug_ILA: process(state) --used for ILA to see what state we're at.
    begin
        case state is
            when S_IDLE =>
                s_state_debug  <= "0000";
            when S_START =>
                s_state_debug  <= "0001";
            when S_REPEATED_START =>
                s_state_debug  <= "0010";
            when S_I2C_ADDRESS =>
                s_state_debug  <= "0011";
            when S_REGISTER_ADDRESS =>
                s_state_debug  <= "0100";
            when S_WRITE_DATA =>
                s_state_debug  <= "0101";
            when S_SHIFT_DATA_IN =>
                s_state_debug  <= "0110";
            when S_SHIFT_DATA_OUT =>
                s_state_debug  <= "0111";
            when S_SEND_ACK =>
                s_state_debug  <= "1000";
            when S_SEND_NACK =>
                s_state_debug  <= "1001";
            when S_WAIT_ACK =>
                s_state_debug  <= "1010";
            when S_WAIT_CYCLE_END =>
                s_state_debug  <= "1011";
			when S_ASSIGN_DATA =>
				s_state_debug  <= "1100";
            when S_STOP_CONDITION =>
                s_state_debug  <= "1101";
            when others =>
                s_state_debug  <= "1111";
        end case;
    end process;
    
    SCL <= SCL_OUT;
    SDA_OUT <= s_sda_out;
    SDA_OE <= s_sda_oe;

    data_read_0 <= s_data_read_0;
    data_read_1 <= s_data_read_1;
    data_read_2 <= s_data_read_2;
    data_read_3 <= s_data_read_3;
    
	I2C_Busy <= s_busy;
    I2C_NACK <= s_i2c_nack;
    I2C_read_ready <= s_read_ready;
	I2C_Done <= s_done;
	
    state_debug <= s_state_debug;

end Behavioral;
