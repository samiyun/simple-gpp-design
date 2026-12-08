library ieee;
use ieee.std_logic_1164.all;

entity decoder4to16 is
    port (
        S  : in  std_logic_vector(3 downto 0);
        OP : out std_logic_vector(15 downto 0)
    );
end decoder4to16;

architecture Behavioral of decoder4to16 is

begin

    process(S)
    begin
        case S is
            when "0000" => OP <= "0000000000000001";
            when "0001" => OP <= "0000000000000010";
            when "0010" => OP <= "0000000000000100";
            when "0011" => OP <= "0000000000001000";
            when "0100" => OP <= "0000000000010000";
            when "0101" => OP <= "0000000000100000";
            when "0110" => OP <= "0000000001000000";
            when "0111" => OP <= "0000000010000000";
            when "1000" => OP <= "0000000100000000";
            when others => OP <= "0000000000000000";
        end case;
    end process;

end Behavioral;


