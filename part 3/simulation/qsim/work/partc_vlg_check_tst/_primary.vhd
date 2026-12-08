library verilog;
use verilog.vl_types.all;
entity partc_vlg_check_tst is
    port(
        P               : in     vl_logic_vector(1 to 7);
        S               : in     vl_logic_vector(1 to 7);
        sampler_rx      : in     vl_logic
    );
end partc_vlg_check_tst;
