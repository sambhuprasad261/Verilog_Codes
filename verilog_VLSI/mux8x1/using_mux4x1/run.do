vlog mux2x1.v
vlog mux4x1.v
vlog mux8x1.v
vlog tb_mux8x1.v
vsim -voptargs=+acc work.tb_s
add wave -position insertpoint sim:/tb_s/*
run -all
