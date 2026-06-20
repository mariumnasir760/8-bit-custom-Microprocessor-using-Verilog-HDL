transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+C:/intelFPGA_lite/18.1/micro8 {C:/intelFPGA_lite/18.1/micro8/gates.v}
vlog -vlog01compat -work work +incdir+C:/intelFPGA_lite/18.1/micro8 {C:/intelFPGA_lite/18.1/micro8/Adder.v}
vlog -vlog01compat -work work +incdir+C:/intelFPGA_lite/18.1/micro8 {C:/intelFPGA_lite/18.1/micro8/Shifter.v}
vlog -vlog01compat -work work +incdir+C:/intelFPGA_lite/18.1/micro8 {C:/intelFPGA_lite/18.1/micro8/Alu.v}
vlog -vlog01compat -work work +incdir+C:/intelFPGA_lite/18.1/micro8 {C:/intelFPGA_lite/18.1/micro8/Regfile.v}
vlog -vlog01compat -work work +incdir+C:/intelFPGA_lite/18.1/micro8 {C:/intelFPGA_lite/18.1/micro8/Memory.v}
vlog -vlog01compat -work work +incdir+C:/intelFPGA_lite/18.1/micro8 {C:/intelFPGA_lite/18.1/micro8/control_unit.v}
vlog -vlog01compat -work work +incdir+C:/intelFPGA_lite/18.1/micro8 {C:/intelFPGA_lite/18.1/micro8/datapath.v}
vlog -vlog01compat -work work +incdir+C:/intelFPGA_lite/18.1/micro8 {C:/intelFPGA_lite/18.1/micro8/micro8.v}

vlog -vlog01compat -work work +incdir+C:/intelFPGA_lite/18.1/micro8 {C:/intelFPGA_lite/18.1/micro8/tb_micro8.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  tb_micro8

add wave *
view structure
view signals
run -all
