onerror {quit -code 1}
onbreak {quit -code 1}
if {![file isdirectory work]} {vlib work}
vlog -sv apb_master.sv apb_slave.sv apb_tb.sv apb_patterns_tb.sv
foreach mode {1 0} {
    vsim -voptargs=+acc -gDEMO_MODE=$mode work.apb_tb -wlf lab2-mode$mode.wlf
    log /apb_tb/*
    run 2 us
    if {[examine -radix unsigned /apb_tb/passed] != 1} {quit -code 1}
    puts "PASS: lab2 DEMO_MODE=$mode"
    quit -sim
}
vsim -voptargs=+acc work.apb_patterns_tb -wlf lab2-patterns.wlf
log /apb_patterns_tb/*
run 2 us
if {[examine -radix unsigned /apb_patterns_tb/passed] != 1} {quit -code 1}
puts {PASS: lab2 patterns}
quit -code 0
