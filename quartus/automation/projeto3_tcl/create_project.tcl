# Project 3 - Quartus II 13.1, Tcl Console
# With no project open: source create_project.tcl
load_package flow

# The source defines one entity and three alternative architectures.
# Copy the entity and the selected architecture to the run directory.
proc selecionar_top_ff3 {origem destino arquitetura} {
    set f [open $origem r]
    fconfigure $f -encoding binary -translation auto
    set texto [read $f]
    close $f
    set inicio [string first "architecture codeonly_arch of flip_flop_d_es is" $texto]
    set bloco [string first "architecture $arquitetura of flip_flop_d_es is" $texto]
    set fim [string first "end $arquitetura;" $texto $bloco]
    if {$inicio < 0 || $bloco < 0 || $fim < 0} {
        error "Check the architecture declarations in Tut1_Proj3_Top.vhd."
    }
    set f [open $destino w]
    fconfigure $f -encoding binary -translation lf
    puts -nonewline $f [string range $texto 0 [expr {$inicio - 1}]]
    puts $f [string range $texto $bloco [expr {$fim + [string length "end $arquitetura;"] - 1}]]
    close $f
}

proc criar_ff3 {raiz arquitetura} {
    if {[is_project_open]} {
        error "Close the project with File > Close Project, then run source again."
    }
    if {[lsearch -exact {codeonly_arch nand3i_arch latch_arch} $arquitetura] < 0} {
        error "Invalid architecture. Use codeonly_arch, nand3i_arch or latch_arch."
    }
    set nome flip_flop_d_tcl
    set modulos [file join $raiz src Tut1_Proj3_Mods.vhd]
    set topo [file join $raiz src Tut1_Proj3_Top.vhd]
    foreach arquivo [list $modulos $topo] {
        if {![file isfile $arquivo]} {error "Missing source: $arquivo. Check the src directory."}
    }
    set n 1
    while {[file exists [file join $raiz [format "teste_%02d" $n]]]} {incr n}
    set pasta [file join $raiz [format "teste_%02d" $n]]
    set anterior [pwd]
    file mkdir $pasta
    set falhou [catch {
        puts "1/4 - Preparing $arquitetura in $pasta"
        set arquivo_top "Top_${arquitetura}.vhd"
        selecionar_top_ff3 $topo [file join $pasta $arquivo_top] $arquitetura
        cd $pasta
        project_new $nome
        puts "2/4 - Configuring Cyclone III and flip_flop_d_es"
        set_global_assignment -name FAMILY "Cyclone III"
        set_global_assignment -name DEVICE AUTO
        set_global_assignment -name TOP_LEVEL_ENTITY flip_flop_d_es
        set_global_assignment -name VHDL_FILE "../src/Tut1_Proj3_Mods.vhd"
        set_global_assignment -name VHDL_FILE $arquivo_top
        set_global_assignment -name PROJECT_OUTPUT_DIRECTORY output_files
        puts "3/4 - Saving assignments"
        export_assignments
        puts "4/4 - Running Analysis & Synthesis"
        execute_module -tool map
    } detalhe]
    cd $anterior
    if {$falhou} {error "Automation failed: $detalhe"}
    puts "SUCCESS: Analysis & Synthesis completed for $arquitetura."
    puts "Project: [file join $pasta ${nome}.qpf]"
    puts "Report: [file join $pasta output_files ${nome}.map.rpt]"
}

# The optional architecture setting applies to one run only.
if {![info exists arquitetura_proj3]} {set arquitetura_proj3 codeonly_arch}
set escolha_ff3 $arquitetura_proj3
unset arquitetura_proj3
criar_ff3 [file dirname [file normalize [info script]]] $escolha_ff3
