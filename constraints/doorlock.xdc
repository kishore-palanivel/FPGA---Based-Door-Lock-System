# ================= CLOCK =================
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk -waveform {0 5} [get_ports clk]


## ================= SWITCHES (DIGIT INPUT) =================
set_property PACKAGE_PIN V17 [get_ports {digit[0]}]
set_property PACKAGE_PIN V16 [get_ports {digit[1]}]
set_property PACKAGE_PIN W16 [get_ports {digit[2]}]
set_property PACKAGE_PIN W17 [get_ports {digit[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digit[*]}]


## ================= PUSH BUTTONS =================
# RESET (BTNU)
set_property PACKAGE_PIN U18 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

# ENTER (UPDATED PIN)
set_property PACKAGE_PIN W19 [get_ports enter]
set_property IOSTANDARD LVCMOS33 [get_ports enter]

# ADMIN MODE (UPDATED PIN)
set_property PACKAGE_PIN R2 [get_ports admin_mode]
set_property IOSTANDARD LVCMOS33 [get_ports admin_mode]

# ADMIN RESET
set_property PACKAGE_PIN T17 [get_ports admin_reset]
set_property IOSTANDARD LVCMOS33 [get_ports admin_reset]


## ================= COUNT LEDs (UPDATED PINS) =================
set_property PACKAGE_PIN L1 [get_ports {count_led[0]}]
set_property PACKAGE_PIN P1 [get_ports {count_led[1]}]
set_property PACKAGE_PIN N3 [get_ports {count_led[2]}]
set_property PACKAGE_PIN P3 [get_ports {count_led[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {count_led[*]}]


## ================= STATUS LEDs =================
# Door Open Indicator
set_property PACKAGE_PIN U16 [get_ports door_open]
set_property IOSTANDARD LVCMOS33 [get_ports door_open]

# System Lock Indicator
set_property PACKAGE_PIN E19 [get_ports system_lock]
set_property IOSTANDARD LVCMOS33 [get_ports system_lock]

set_property PACKAGE_PIN J1 [get_ports servo]
set_property IOSTANDARD LVCMOS33 [get_ports servo]