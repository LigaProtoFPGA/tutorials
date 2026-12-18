# Project 2 | ModelSim-Altera | TB1
# Run from the project folder in the ModelSim Transcript.
onerror {abort}
set raiz [pwd]
set circuito [file join $raiz src Tut1_Proj2.vhd]
set banco [file join $raiz src Tut1_Proj2_TB1.vhd]
foreach arquivo [list $circuito $banco] {
    if {![file isfile $arquivo]} {
        error "Missing file: $arquivo. Check the current directory with pwd."
    }
}
set pasta_sim [file join $raiz simulacao_tb1]
file mkdir $pasta_sim
cd $pasta_sim
if {![file exists work]} {
    vlib work
}
vmap work work
vcom -93 -work work $circuito
vcom -93 -work work $banco
vsim work.soma4b_tb1
view wave
add wave -radix unsigned sim:/soma4b_tb1/aa
add wave -radix unsigned sim:/soma4b_tb1/bb
add wave -radix unsigned sim:/soma4b_tb1/soma
run 40 ns
wave zoom full
puts "TB1: simulation ran for 40 ns. Inspect aa, bb and soma in the Wave window."
