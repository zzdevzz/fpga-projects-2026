library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity debounce_edges is
    generic (
        timeout_cycles : integer := 1000000
    );
    port (
        clk              : in  std_logic;
        switch           : in  std_logic;
        switch_debounced : out std_logic;
        switch_rising_edge : out std_logic;
        switch_falling_edge : out std_logic
    );
end entity;

architecture rtl of debounce_edges is

    component debouncer is
        generic (
            timeout_cycles : integer := 1000000
        );
        port (
            clk              : in  std_logic;
            switch           : in  std_logic;
            switch_debounced : out std_logic
        );
    end component;
    
    component Pulse_Edges is
      Port ( 
        clk : in std_logic;
        source: in std_logic;
        edge_rising: out std_logic;
        edge_falling: out std_logic
      );
    end component;
    
    signal s_clk : std_logic;
    signal s_source : std_logic;
    signal s_switch_debounced : std_logic;


begin
    
    Debounce : debouncer 
        generic map (
            timeout_cycles => timeout_cycles
        )
        port map(
            clk => clk,
            switch => switch,
            switch_debounced => s_switch_debounced
        );

    
    E_pulses: Pulse_Edges 
      Port map ( 
        clk => clk,
        source => s_switch_debounced,
        edge_rising => switch_rising_edge,
        edge_falling => switch_falling_edge
      );

    switch_debounced <= s_switch_debounced;

--    process(clk)
--    begin
--        if rising_edge(clk) then

--        end if;
--    end process;

end architecture;