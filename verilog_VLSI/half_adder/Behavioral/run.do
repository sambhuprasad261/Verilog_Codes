

vlog tb_half_addr_behav.v
vsim work.tb_b
run -all
vsim work.tb_b -voptargs=+acc
add wave -position insertpoint sim:/tb_b/dut/*
run -all