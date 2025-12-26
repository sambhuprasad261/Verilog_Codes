

vlog priority_4x2_df.v
vlog tb_priority_4x2_df.v
vsim work.tb_d -voptargs=+acc
add wave -position insertpoint sim:/tb_d/dut/*
run -all
