vlog int_ctrl_tb.v
vsim tb  +testname=low_per_high_prio
add wave -r sim:/tb/dut/*
run -all
