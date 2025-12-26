
vlog tb_half_adder.v
vsim work.tb
run -all
vsim work.tb -voptargs=+acc
add wave -position insertpoint sim:/tb/dut/*
run -all