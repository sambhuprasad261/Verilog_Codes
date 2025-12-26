vlog sync_des.v
vsim work.tb -voptargs=+acc
add wave -position insertpoint sim:/tb/dut/*
run -all

