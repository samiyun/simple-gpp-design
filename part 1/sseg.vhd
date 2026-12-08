library ieee;
use ieee.std_logic_1164.all;

entity sseg is
    port (
        bcd  : in  std_logic_vector(3 downto 0);
        leds : out std_logic_vector(1 to 7)
    );
end entity sseg;

architecture Behavior of sseg is
begin
    process (bcd)
    begin
        case bcd is
            -- Active-low segments in abcdefg order
            when "0000" => leds <= "0000001"; -- 0
            when "0001" => leds <= "1001111"; -- 1
            when "0010" => leds <= "0010010"; -- 2
            when "0011" => leds <= "0000110"; -- 3
            when "0100" => leds <= "1001100"; -- 4
            when "0101" => leds <= "0100100"; -- 5
            when "0110" => leds <= "0100000"; -- 6
            when "0111" => leds <= "0001111"; -- 7
            when "1000" => leds <= "0000000"; -- 8
            when "1001" => leds <= "0000100"; -- 9
            when "1010" => leds <= "0001000"; -- A
            when "1011" => leds <= "1100000"; -- b
            when "1100" => leds <= "0110001"; -- C
            when "1101" => leds <= "1000010"; -- d
            when "1110" => leds <= "0110000"; -- E
            when "1111" => leds <= "0111000"; -- F
            when others => leds <= "0110000"; -- E for invalid input
        end case;
    end process;
end architecture Behavior;


