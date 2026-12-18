# Project 3 | ModelSim-Altera | TB1 | codeonly_arch
# In the Transcript, change to projeto3_tcl and run do simulate_tb1.do
onerror {abort}
set raiz [pwd]
set modulos [file join $raiz src Tut1_Proj3_Mods.vhd]
set topo [file join $raiz src Tut1_Proj3_Top.vhd]
set banco [file join $raiz src Tut1_Proj3_TB1.vhd]
foreach arquivo [list $modulos $topo $banco] {
    if {![file isfile $arquivo]} {error "Missing source: $arquivo. Check the current directory with pwd."}
}
set pasta_sim [file join $raiz simulacao_tb1]
file mkdir $pasta_sim
cd $pasta_sim
if {![file exists work]} {vlib work}
vmap work work
vcom -93 -work work $modulos
vcom -93 -work work $topo
vcom -93 -work work $banco
vsim work.flip_flop_d_es_tb1
view wave
foreach sinal {preset clear clk ent saida saida_n} {
    add wave sim:/flip_flop_d_es_tb1/$sinal
}
# Keep external signals visible even if internal signals are optimized away.
foreach sinal {o_nand3_1 o_nand3_2 o_nand3_3 o_nand3_4 o_nand3_5 o_nand3_6} {
    if {[catch {add wave sim:/flip_flop_d_es_tb1/uut/$sinal}]} {
        puts "Internal signal unavailable: $sinal"
    }
}
run 80 ns
wave zoom full
puts "TB1 - codeonly_arch: simulation ran for 80 ns. Inspect saida and saida_n in the Wave window."
