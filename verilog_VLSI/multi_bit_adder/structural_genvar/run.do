vlog full_adder_bit.v
vlog full_adder_gen.v
vlog tb_full_adder_gen.v +define+WIDTH_TB=10
vsim -voptargs=+acc work.tb_g
add wave -position insertpoint sim:/tb_g/dut/*
run -all