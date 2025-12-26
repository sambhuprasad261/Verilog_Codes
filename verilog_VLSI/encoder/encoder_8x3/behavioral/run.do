

vlog encode_8x1.v
vlog tb_8x3_encoder.v
vsim work.tb_b -voptargs=+acc
add wave -position insertpoint sim:/tb_b/dut/*
run -all
