vlib work
vlog async_fifo_testcase_tb.v
vsim tb +test_case=CONCURRENT
add wave -r sim:/tb/dut/*
#do wave.do
run -all
