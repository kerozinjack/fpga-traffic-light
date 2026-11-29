set root [file dirname [file normalize [info script]]]

create_project traffic_moore_delayed [file join $root vivado] -part xc7z010clg400-1

set src [file join $root traffic_moore_delayed.srcs]

add_files -fileset sources_1 [list \
    [file join $src sources_1 imports new clkdiv.vhd] \
    [file join $src sources_1 new traffic_moore.vhd] \
    [file join $src sources_1 new traffic_moore_top.vhd]]

add_files -fileset constrs_1 \
    [file join $src constrs_1 new traffic_moore.xdc]

add_files -fileset sim_1 \
    [file join $src sim_1 new traffic_moore_tb.vhd]

set_property top traffic_moore_top [get_filesets sources_1]
set_property top tb_traffic_moore [get_filesets sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
