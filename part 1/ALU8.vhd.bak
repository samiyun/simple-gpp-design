
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU8 is
    port (
        Clock : in std_logic;
        A     : in std_logic_vector(7 downto 0);
        B     : in std_logic_vector(7 downto 0);
        OP    : in std_logic_vector(15 downto 0);
        R1    : out std_logic_vector(3 downto 0);
        R2    : out std_logic_vector(3 downto 0);
        Neg   : out std_logic
    );
end entity ALU8;

architecture rtl of ALU8 is

    signal result_reg : std_logic_vector(7 downto 0)
                        := (others => '0');
    signal neg_reg : std_logic := '0';

begin

    process(Clock)
        variable temp : std_logic_vector(7 downto 0);
    begin
        if rising_edge(Clock) then

            temp := (others => '0');
            neg_reg <= '0';

            case OP is

                -- Function 1: Difference A - B
                when "0000000000000001" =>
                    temp := std_logic_vector(unsigned(A) - unsigned(B));

                    if unsigned(A) < unsigned(B) then
                        neg_reg <= '1';
                    end if;

                -- Function 2: Two's complement of B
                when "0000000000000010" =>
                    temp := std_logic_vector(unsigned(not B) + 1);

                -- Function 3: Swap lower 4 bits of A and B
                -- Display modified A
                when "0000000000000100" =>
                    temp := A(7 downto 4) & B(3 downto 0);

                -- Function 4: Null output
                when "0000000000001000" =>
                    temp := (others => '0');

                -- Function 5: Decrement B by 5
                when "0000000000010000" =>
                    temp := std_logic_vector(unsigned(B) - 5);

                -- Function 6: Reverse bit order of A
                when "0000000000100000" =>
                    temp(7) := A(0);
                    temp(6) := A(1);
                    temp(5) := A(2);
                    temp(4) := A(3);
                    temp(3) := A(4);
                    temp(2) := A(5);
                    temp(1) := A(6);
                    temp(0) := A(7);

                -- Function 7: Shift B left by 3, input bits = 1
                when "0000000001000000" =>
                    temp := B(4 downto 0) & "111";

                -- Function 8: Increment A by 3
                when "0000000010000000" =>
                    temp := std_logic_vector(unsigned(A) + 3);

                -- Function 9: Invert all bits of B
                when "0000000100000000" =>
                    temp := not B;

                -- Invalid operation
                when others =>
                    temp := (others => '0');
                    neg_reg <= '0';

            end case;

            result_reg <= temp;

        end if;
    end process;

    -- Split result into two hexadecimal digits
    R1 <= result_reg(3 downto 0);
    R2 <= result_reg(7 downto 4);

    -- Negative indicator
    Neg <= neg_reg;

end architecture rtl;



