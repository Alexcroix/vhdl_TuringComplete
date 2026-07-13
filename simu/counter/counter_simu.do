vlib work

vcom -93 ../../src/incrementer/incrementer.vhd
vcom -93 ../../src/register/8_bits/register_8_bits.vhd

vcom -93 ../../src/counter/counter.vhd
vcom -93 counter_tb.vhd

vsim counter_tb

view signals
add wave *

run -all
wave zoom full
