vlog half_sub.v

vlog full_half_sub.v
vlog tb_full_half_sub.v

vsim -voptargs=+acc work.tb_s
add wave -position insertpoint sim:/tb_s/dut/*
run -all
