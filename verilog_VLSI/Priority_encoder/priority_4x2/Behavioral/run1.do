

vlog priority_4x2_behav.v
vlog tb_priority_4x2_behav.v
vsim work.tb_b -voptargs=+acc
add wave -position insertpoint sim:/tb_b/dut/*
run -all
