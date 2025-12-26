vlog mux8x1.v
vlog tb_mux8x1.v
vsim work.tb_b -voptargs=+acc
add wave -position insertpoint sim:/tb_b/dut/*
run -all