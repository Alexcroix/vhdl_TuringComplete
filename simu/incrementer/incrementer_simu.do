vlib work

vcom -93 ../../src/incrementer/incrementer.vhd
vcom -93 incrementer_tb.vhd

vsim incrementer_tb

view signals
add wave *

run -all
wave zoom full
