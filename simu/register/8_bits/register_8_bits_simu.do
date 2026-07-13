vlib work

vcom -93 ../../../src/register/8_bits/register_8_bits.vhd
vcom -93 register_8_bits_tb.vhd

vsim register_8_bits_tb

view signals
add wave *

run -all
wave zoom full
