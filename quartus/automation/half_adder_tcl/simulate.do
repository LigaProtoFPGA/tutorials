# Run in the ModelSim Transcript after changing to half_adder_tcl.
# Run the original tutorial stimulus sequence.
onerror {abort}
set base_dir [pwd]
set design_file [file join $base_dir src halfadd.vhd]
set testbench_file [file join $base_dir src Tut1_Proj1_TB.vhd]
foreach input_file [list $design_file $testbench_file] {
    if {![file isfile $input_file]} {
        error "Source file not found: $input_file. Change to the half_adder_tcl directory first."
    }
}

# Keep simulation products in a separate directory.
set simulation_dir [file join $base_dir simulation_tcl]
file mkdir $simulation_dir
cd $simulation_dir
if {![file exists work]} {
    vlib work
}
vmap work work

# Compile the circuit before the testbench, using VHDL-93.
vcom -93 -work work $design_file
vcom -93 -work work $testbench_file
vsim work.halfadd_tb

# Record and display the testbench signals before advancing time.
view wave
add wave sim:/halfadd_tb/aa
add wave sim:/halfadd_tb/bb
add wave sim:/halfadd_tb/soma
add wave sim:/halfadd_tb/vaium
run 40 ns
wave zoom full
puts "Simulation reached 40 ns. Compare the waveforms with the half-adder truth table."
