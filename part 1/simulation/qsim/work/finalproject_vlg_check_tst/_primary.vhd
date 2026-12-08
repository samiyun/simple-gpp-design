library verilog;
use verilog.vl_types.all;
entity finalproject_vlg_check_tst is
    port(
        F               : in     vl_logic_vector(1 to 7);
        L               : in     vl_logic_vector(1 to 7);
        Negative        : in     vl_logic;
        S               : in     vl_logic_vector(1 to 7);
        sampler_rx      : in     vl_logic
    );
end finalproject_vlg_check_tst;
