vlib work

vcom -93 ../../../src/register/generic/register_generic.vhd
vcom -93 register_generic_tb.vhd

vsim register_generic_tb

view signals
add wave *

run -all
wave zoom full
