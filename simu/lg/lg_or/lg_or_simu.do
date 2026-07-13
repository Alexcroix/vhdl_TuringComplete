vlib work

vcom -93 ../../../src/lg/lg_or/lg_or.vhd
vcom -93 lg_or_tb.vhd

vsim lg_or_tb

view signals
add wave *

run -all
wave zoom full
