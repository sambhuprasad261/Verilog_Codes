
vlog mux8x1_df.v
vlog tb_mux8x1.v
vsim -voptargs=+acc work.tb_d
add wave -position insertpoint sim:/tb_d/*
run -all