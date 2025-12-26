vlog half_adder.v
vlog full_addr_inst.v
vlog four_bit_FA.v
vlog tb_full_adder_inst.v
vsim work.tb_I -voptargs=+acc
add wave -position insertpoint sim:/tb_I/dut/*
run -all
