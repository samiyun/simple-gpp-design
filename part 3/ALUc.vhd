
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALUc is
    port (
        Clock      : in std_logic;
        A          : in std_logic_vector(7 downto 0);
        B          : in std_logic_vector(7 downto 0);
        OP         : in std_logic_vector(15 downto 0);
        student_id : in std_logic_vector(3 downto 0);

        YN         : out std_logic_vector(3 downto 0)
    );
end entity ALUc;

architecture rtl of ALUc is
begin

    process(student_id)
    begin
        -- Part 3(c): Check odd parity
        if (student_id(3) xor
            student_id(2) xor
            student_id(1) xor
            student_id(0)) = '1' then

            YN <= "1010"; -- y: odd parity

        else
            YN <= "1011"; -- n: even parity
        end if;
    end process;

end architecture rtl;
