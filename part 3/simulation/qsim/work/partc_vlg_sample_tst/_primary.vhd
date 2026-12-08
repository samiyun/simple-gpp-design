library verilog;
use verilog.vl_types.all;
entity partc_vlg_sample_tst is
    port(
        A               : in     vl_logic_vector(7 downto 0);
        B               : in     vl_logic_vector(7 downto 0);
        Clock           : in     vl_logic;
        Reset_A         : in     vl_logic;
        reset_B         : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end partc_vlg_sample_tst;
