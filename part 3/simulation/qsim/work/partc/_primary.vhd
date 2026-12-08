library verilog;
use verilog.vl_types.all;
entity partc is
    port(
        P               : out    vl_logic_vector(1 to 7);
        Clock           : in     vl_logic;
        Reset_A         : in     vl_logic;
        A               : in     vl_logic_vector(7 downto 0);
        reset_B         : in     vl_logic;
        B               : in     vl_logic_vector(7 downto 0);
        S               : out    vl_logic_vector(1 to 7)
    );
end partc;
