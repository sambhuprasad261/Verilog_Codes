
vlog mux8x1_struc.v
vlog tb_mux8x1_struc.v
vsim -voptargs=+acc work.tb_s
add wave -position insertpoint sim:/tb_s/*
run -all
