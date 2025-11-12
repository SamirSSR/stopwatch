set_property PACKAGE_PIN U14 [get_ports {count[3]}]
set_property PACKAGE_PIN U19 [get_ports {count[2]}]
set_property PACKAGE_PIN W22 [get_ports {count[1]}]
set_property PACKAGE_PIN V22 [get_ports {count[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {count[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {count[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {count[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {count[0]}]
set_property PACKAGE_PIN Y9 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk -waveform {0 5} [get_ports clk]
set_property PACKAGE_PIN N15 [get_ports reset]
set_property PACKAGE_PIN P16 [get_ports btn_in]
set_property IOSTANDARD LVCMOS33 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports btn_in]


# PMOD JA - top and bottom 8 data pins
set_property PACKAGE_PIN Y11 [get_ports {ssd[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {ssd[0]}]

set_property PACKAGE_PIN AA11 [get_ports {ssd[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {ssd[1]}]

set_property PACKAGE_PIN AB11 [get_ports {ssd[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {ssd[2]}]

set_property PACKAGE_PIN AB10 [get_ports {ssd[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {ssd[3]}]

set_property PACKAGE_PIN AA9 [get_ports {ssd[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {ssd[4]}]

set_property PACKAGE_PIN AA8 [get_ports {ssd[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {ssd[5]}]

set_property PACKAGE_PIN Y8 [get_ports {ssd[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {ssd[6]}]

set_property PACKAGE_PIN Y7 [get_ports {ssd[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {ssd[7]}]

