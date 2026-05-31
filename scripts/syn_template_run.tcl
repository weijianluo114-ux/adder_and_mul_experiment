gui_start

#设置设计的总路径
set DESIGNS_PATH "/home/ic/Desktop/adder_and_mul_experiment/designs"
#设置rtl代码的具体目录
set RTL_PATH "/adders/csa/rtl"
read_file -format verilog "${DESIGNS_PATH}${RTL_PATH}/add_4_skip.v"
read_file -format verilog "${DESIGNS_PATH}${RTL_PATH}/add_8_skip.v"
read_file -format verilog "${DESIGNS_PATH}${RTL_PATH}/add_16_skip.v"
read_file -format verilog "${DESIGNS_PATH}${RTL_PATH}/add_32_skip.v"

current_design add_32_skip

set_operating_conditions -library typical typical

set_driving_cell -lib_cell INVX12 -library typical [all_inputs]

set_fanout_load 2 [all_outputs]
set_wire_load_model -name tsmc18_wl10 -library typical

create_clock -name "clock" -period 10 -waveform { 0.000 5  }  { clk  }
set_dont_touch_network  [ find clock clock ]

set_input_delay -max 3 -clock clock $all_in_ex_clk_rstn
set_output_delay -max 3 -clock clock [all_outputs]

compile -exact_map

uplevel #0 { report_timing -path full -delay max -nworst 1 -max_paths 1 -significant_digits 2 -sort_by group }
uplevel #0 { report_area -nosplit }

write -hierarchy -format ddc
write -hierarchy -format verilog -output  /home/ic/Desktop/skr/digital_project/serial_multiplier/unsigned/rtl/serial_multiplier_16bit_post.v
write_sdf serial_multiplier_16bit.sdf
write_sdc serial_multiplier_16bit.sdc

quit