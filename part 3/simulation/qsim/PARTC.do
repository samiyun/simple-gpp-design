onerror {quit -f}
vlib work
vlog -work work PARTC.vo
vlog -work work PARTC.vt
vsim -novopt -c -t 1ps -L cycloneii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.PARTC_vlg_vec_tst
vcd file -direction PARTC.msim.vcd
vcd add -internal PARTC_vlg_vec_tst/*
vcd add -internal PARTC_vlg_vec_tst/i1/*
add wave /*
run -all
