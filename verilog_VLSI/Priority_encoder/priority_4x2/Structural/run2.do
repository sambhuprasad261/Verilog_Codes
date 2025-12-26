

vlog priority_4x2_struc.v
vlog tb_priority_4x2_struc.v
vsim work.tb_s -voptargs=+acc
add wave -position insertpoint sim:/tb_s/dut/*
run -all
