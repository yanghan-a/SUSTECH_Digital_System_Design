set_property PACKAGE_PIN E3 [get_ports clock]
set_property PACKAGE_PIN P18 [get_ports reset]

set_property PACKAGE_PIN J15 [get_ports {n[0]}]
set_property PACKAGE_PIN L16 [get_ports {n[1]}]
set_property PACKAGE_PIN M13 [get_ports {n[2]}]
set_property PACKAGE_PIN R15 [get_ports {n[3]}]
set_property PACKAGE_PIN R17 [get_ports {n[4]}]
set_property PACKAGE_PIN T18 [get_ports {n[5]}]


set_property PACKAGE_PIN L18 [get_ports {seg[6]}]
set_property PACKAGE_PIN T11 [get_ports {seg[5]}]
set_property PACKAGE_PIN P15 [get_ports {seg[4]}]
set_property PACKAGE_PIN K13 [get_ports {seg[3]}]
set_property PACKAGE_PIN K16 [get_ports {seg[2]}]
set_property PACKAGE_PIN R10 [get_ports {seg[1]}]
set_property PACKAGE_PIN T10 [get_ports {seg[0]}]


set_property PACKAGE_PIN J17 [get_ports {select_signal[0]}]
set_property PACKAGE_PIN J18 [get_ports {select_signal[1]}]
set_property PACKAGE_PIN T9 [get_ports {select_signal[2]}]
set_property PACKAGE_PIN J14 [get_ports {select_signal[3]}]
set_property PACKAGE_PIN P14 [get_ports {select_signal[4]}]
set_property PACKAGE_PIN T14 [get_ports {select_signal[5]}]
set_property PACKAGE_PIN K2 [get_ports {select_signal[6]}]
set_property PACKAGE_PIN U13 [get_ports {select_signal[7]}]

set_property PACKAGE_PIN H17 [get_ports ready]
set_property IOSTANDARD LVCMOS33 [get_ports ready]

set_property IOSTANDARD LVCMOS33 [get_ports clock]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

set_property IOSTANDARD LVCMOS33 [get_ports {seg[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[6]}]

set_property IOSTANDARD LVCMOS33 [get_ports {select_signal[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {select_signal[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {select_signal[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {select_signal[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {select_signal[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {select_signal[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {select_signal[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {select_signal[7]}]


set_property IOSTANDARD LVCMOS33 [get_ports {n[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {n[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {n[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {n[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {n[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {n[5]}]


create_clock -period 10.000 -waveform {0.000 5.000} [get_ports clock]
