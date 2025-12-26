
vsim work.tb_I -voptargs=+acc
add wave -position insertpoint sim:/tb_I/dut/*
run -all