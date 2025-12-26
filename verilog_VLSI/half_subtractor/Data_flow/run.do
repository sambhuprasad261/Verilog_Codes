vlog hal_sub_df.v
vlog tb_half_sub_df.v

vsim -voptargs=+acc work.tb_d
add wave -position insertpoint sim:/tb_d/dut/*
run -all
