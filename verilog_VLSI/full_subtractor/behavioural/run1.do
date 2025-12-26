vlog full_adder_behav.v
vlog tb_full_sub_behav.v

vsim -voptargs=+acc work.tb_b
add wave -position insertpoint sim:/tb_b/dut/*
run -all


