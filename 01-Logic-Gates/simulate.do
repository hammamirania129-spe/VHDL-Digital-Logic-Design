if {![file exists work]} {vlib work}
vcom -2008 portes.vhd tb_portes.vhd
vsim work.tb_portes
add wave -r sim:/tb_portes/*
run -all
wave zoom full
