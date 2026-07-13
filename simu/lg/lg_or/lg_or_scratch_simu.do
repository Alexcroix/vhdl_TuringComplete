vlib work

vcom -93 ../../../src/lg/lg_nand/lg_nand.vhd
vcom -93 ../../../src/lg/lg_not/lg_not.vhd
vcom -93 ../../../src/lg/lg_or/lg_or_scratch.vhd
vcom -93 lg_or_tb.vhd

vsim lg_or_tb

view signals
add wave *

run -all
wave zoom full
