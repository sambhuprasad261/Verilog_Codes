vlog full_adder_behav.v
vlog tb_full_adder_behav.v

vsim work.tb_b -voptargs=+acc
add wave -position insertpoint sim:/tb_b/dut/*
run -all
