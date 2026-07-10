## Basys 3 (Artix-7 XC7A35T-1CPG236C) pin constraints for the 1-bit
## full-adder hardware demo: inputs on slide switches, outputs on LEDs.

## Switches
set_property PACKAGE_PIN V17 [get_ports {A}]
set_property IOSTANDARD LVCMOS33 [get_ports {A}]

set_property PACKAGE_PIN V16 [get_ports {B}]
set_property IOSTANDARD LVCMOS33 [get_ports {B}]

set_property PACKAGE_PIN W16 [get_ports {Cin}]
set_property IOSTANDARD LVCMOS33 [get_ports {Cin}]

## LEDs
set_property PACKAGE_PIN U16 [get_ports {S}]
set_property IOSTANDARD LVCMOS33 [get_ports {S}]

set_property PACKAGE_PIN E19 [get_ports {Cout}]
set_property IOSTANDARD LVCMOS33 [get_ports {Cout}]
