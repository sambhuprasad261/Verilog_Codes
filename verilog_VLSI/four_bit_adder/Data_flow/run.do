vlog full_adder_df.v
vlog tb_full_adder_df.v

vsim -voptargs=+acc work.tb_d
add wave -position insertpoint sim:/tb_d/dut/*
run -all
