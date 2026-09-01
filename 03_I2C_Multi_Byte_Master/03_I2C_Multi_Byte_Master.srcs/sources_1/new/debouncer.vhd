library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity debouncer is
    generic (
        timeout_cycles : integer := 1000000
    );
    port (
        clk              : in  std_logic;
        switch           : in  std_logic;
        switch_debounced : out std_logic
    );
end entity;

architecture rtl of debouncer is

    signal debounced : std_logic := '0';
    signal counter   : integer range 0 to timeout_cycles - 1 := 0;

begin

    switch_debounced <= debounced;

    process(clk)
    begin
        if rising_edge(clk) then

            if switch = debounced then

                -- Input agrees with our current accepted value.
                -- Nothing is changing, so reset debounce counter.
                counter <= 0;

            else

                -- Input is different.
                -- Wait and see if it stays different long enough.
                if counter < timeout_cycles - 1 then
                    counter <= counter + 1;

                else
                    -- It remained stable for the timeout period.
                    -- Accept the new value.
                    debounced <= switch;
                    counter   <= 0;
                end if;

            end if;

        end if;
    end process;

end architecture;