library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity StudentFSM is
    port (
        Clock         : in  std_logic;
        current_state : out std_logic_vector(3 downto 0);
        student_id    : out std_logic_vector(3 downto 0)
    );
end entity StudentFSM;

architecture rtl of StudentFSM is
    signal state : unsigned(3 downto 0) := (others => '0');

begin
    process(Clock)
    begin
        if rising_edge(Clock) then
            if state = to_unsigned(8, state'length) then
                state <= (others => '0');
            else
                state <= state + 1;
            end if;
        end if;
    end process;

    current_state <= std_logic_vector(state);

    with state select student_id <=
        "0101" when "0000", -- state 0 -> digit 5
        "0000" when "0001", -- state 1 -> digit 0
        "0001" when "0010", -- state 2 -> digit 1
        "0011" when "0011", -- state 3 -> digit 3
        "0001" when "0100", -- state 4 -> digit 1
        "0010" when "0101", -- state 5 -> digit 2
        "0101" when "0110", -- state 6 -> digit 5
        "0001" when "0111", -- state 7 -> digit 1
        "0001" when "1000", -- state 8 -> digit 1
        "1110" when others; -- E for invalid state

end architecture rtl;
