library ieee;
use ieee.std_logic_1164.all;

entity register8 is
    port (
        A     : in  std_logic_vector(7 downto 0);
        Reset : in  std_logic;
        Clock : in  std_logic;
        Q     : out std_logic_vector(7 downto 0)
    );
end register8;

architecture Behavioral of register8 is
begin
    process (Reset, Clock)
    begin
        if Reset = '0' then
            Q <= "00000000";
        elsif rising_edge(Clock) then
            Q <= A;
        end if;
    end process;
end Behavioral; 
