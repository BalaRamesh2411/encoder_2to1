vlib work
vlog encoder_2to1_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all
