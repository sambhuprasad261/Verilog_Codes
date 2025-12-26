vlog mux8x1.v
vlog tb_mux8x1.v
vsim work.tb -voptargs=+acc
add wave -position insertpoint sim:/tb/dut/*
run -all