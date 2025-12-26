
vlog mem_tb.v

vsim -voptargs=+acc work.tb +testname=test_bd_write_fd_read

add wave -position insertpoint sim:/tb/dut/*

run -all

