vlog mux2x1_df.v
vlog tb_mux2x1_df.v
vsim -voptargs=+acc work.tb_d
add wave -position insertpoint sim:/tb_d/dut/*
run -all
