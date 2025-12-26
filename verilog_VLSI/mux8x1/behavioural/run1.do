
vlog mux8x1_struc.v
vlog tb_mux8x1_struc.v
vsim work.tb_s -voptargs=+acc
add wave -position insertpoint sim:/tb_s/dut/*
run -all