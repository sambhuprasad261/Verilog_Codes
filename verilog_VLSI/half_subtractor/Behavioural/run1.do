vlog half_sub_behav.v
vlog tb_half_sub_behav.v

vsim -voptargs=+acc work.tb_b
add wave -position insertpoint sim:/tb_b/dut/*
run -all
