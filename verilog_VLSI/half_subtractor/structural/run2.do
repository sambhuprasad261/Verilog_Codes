vlog half_sub_struc.v
vlog tb_half_sub_struc.v

vsim -voptargs=+acc work.tb_s
add wave -position insertpoint sim:/tb_s/dut/*
run -all
