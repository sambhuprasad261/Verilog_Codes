vsim work.full_adder_df -voptargs=+acc
add wave -position insertpoint sim:/full_adder_df/*
run -all
vsim -voptargs=+acc work.tb_d
add wave -position insertpoint sim:/tb_d/dut/*
run -all
