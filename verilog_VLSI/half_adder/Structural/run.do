

vlog tb_half_addr_struc.v
vsim -sv_seed 328 work.tb_s
run -all
vsim work.tb_s -voptargs=+acc
add wave -position insertpoint sim:/tb_s/dut/*
run -all
