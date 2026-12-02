if {![file exists work]} {vlib work}
vcom -2008 fonctions.vhd tb_fonctions.vhd
vsim work.tb_fonctions
add wave -r sim:/tb_fonctions/*
run -all
wave zoom full
