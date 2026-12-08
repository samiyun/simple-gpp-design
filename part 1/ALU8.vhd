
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
    begin
        if rising_edge(Clock) then

            neg_reg <= '0';

            case OP is

                -- Function 1: Addition
                when "0000000000000001" =>
                    result_reg <= std_logic_vector(unsigned(A) + unsigned(B));

                -- Function 2: Subtraction
                when "0000000000000010" =>
                    result_reg <= std_logic_vector(unsigned(A) - unsigned(B));

                    if unsigned(A) < unsigned(B) then
                        neg_reg <= '1';
                    end if;

                -- Function 3: NOT A
                when "0000000000000100" =>
                    result_reg <= not A;

                -- Function 4: NAND
                when "0000000000001000" =>
                    result_reg <= not (A and B);

                -- Function 5: NOR
                when "0000000000010000" =>
                    result_reg <= not (A or B);

                -- Function 6: AND
                when "0000000000100000" =>
                    result_reg <= A and B;

                -- Function 7: XOR
                when "0000000001000000" =>
                    result_reg <= A xor B;

                -- Function 8: OR
                when "0000000010000000" =>
                    result_reg <= A or B;

                -- Function 9: XNOR
                when "0000000100000000" =>
                    result_reg <= A xnor B;

                -- Invalid operation
                when others =>
                    result_reg <= (others => '0');
                    neg_reg <= '0';

            end case;
        end if;
    end process;

    -- Split the result into two hexadecimal digits
    R1 <= result_reg(3 downto 0);
    R2 <= result_reg(7 downto 4);

    -- Negative indicator
    Neg <= neg_reg;

end architecture rtl;



