vlog mux2x1.v
vlog tb_mux2x1.v
vsim -voptargs=+acc work.tb_b
add wave -position insertpoint sim:/tb_b/dut/*
run -all
