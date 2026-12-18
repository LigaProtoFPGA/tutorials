# Project 2 | ModelSim-Altera | TB2
# Run from the project folder in the ModelSim Transcript.
onerror {abort}
set raiz [pwd]
set circuito [file join $raiz src Tut1_Proj2.vhd]
set banco [file join $raiz src Tut1_Proj2_TB2.vhd]
foreach arquivo [list $circuito $banco] {
    if {![file isfile $arquivo]} {
        error "Missing file: $arquivo. Check the current directory with pwd."
    }
}
set pasta_sim [file join $raiz simulacao_tb2]
file mkdir $pasta_sim
cd $pasta_sim
if {![file exists work]} {
    vlib work
}
vmap work work
vcom -93 -work work $circuito
vcom -93 -work work $banco
vsim work.soma4b_tb2
view wave
add wave -radix unsigned sim:/soma4b_tb2/aa
add wave -radix unsigned sim:/soma4b_tb2/bb
add wave -radix unsigned sim:/soma4b_tb2/soma
run 2560 ns
wave zoom full
puts "TB2: simulation ran for 2560 ns. Inspect aa, bb and soma in the Wave window."
