

vlog comp_1bit.v
vlog comp_df.v
vlog tb_comp_df.v
vsim work.tb_b -voptargs=+acc
add wave -position insertpoint sim:/tb_b/dut/*
run -all
