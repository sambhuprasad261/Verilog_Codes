

vlog encode4x2_df.v
vlog tb_encode_4x2.v
vsim work.tb_d -voptargs=+acc
add wave -position insertpoint sim:/tb_d/dut/*
run -all
