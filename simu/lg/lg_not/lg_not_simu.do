vlib work

vcom -93 ../../../src/lg/lg_not/lg_not.vhd
vcom -93 lg_not_tb.vhd

vsim lg_not_tb

view signals
add wave *

run -all
wave zoom full
