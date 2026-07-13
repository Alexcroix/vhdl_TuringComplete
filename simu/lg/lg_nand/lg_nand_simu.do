vlib work

vcom -93 ../../../src/lg/lg_nand/lg_nand.vhd
vcom -93 lg_nand_tb.vhd

vsim lg_nand_tb

view signals
add wave *

run -all
wave zoom full
