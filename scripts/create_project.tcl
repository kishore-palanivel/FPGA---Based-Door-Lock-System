# Recreate the original design using repository-relative paths.
set root [file normalize [file join [file dirname [info script]] ..]]
create_project doorlock [file join $root build doorlock] -part xc7a35tcpg236-1
add_files -norecurse [file join $root rtl doorlock.v]
add_files -fileset constrs_1 -norecurse [file join $root constraints doorlock.xdc]
set_property top doorlock_servo [get_filesets sources_1]
update_compile_order -fileset sources_1
