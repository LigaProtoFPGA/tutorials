# Project 2 | 4-bit adder | Quartus II 13.1 (Tcl Console)
# The Quartus GUI provides project commands through project_ui.
load_package flow

proc criar_soma4b {raiz} {
    set nome soma4b_tcl
    set fonte [file join $raiz src Tut1_Proj2.vhd]
    if {[is_project_open]} {
        error "Close the project with File > Close Project, then run source again."
    }
    if {![file isfile $fonte]} {
        error "Missing source: $fonte. Check the src directory."
    }

    # Use the first available directory to preserve previous runs.
    set n 1
    set pasta [file join $raiz [format "teste_%02d" $n]]
    while {[file exists $pasta]} {
        incr n
        set pasta [file join $raiz [format "teste_%02d" $n]]
    }
    set anterior [pwd]
    file mkdir $pasta
    puts "Run directory: $pasta"
    set falhou [catch {
        cd $pasta
        puts "1/4 - Creating project $nome"
        project_new $nome

        puts "2/4 - Setting the device family, top-level entity and VHDL source"
        set_global_assignment -name FAMILY "Cyclone III"
        set_global_assignment -name DEVICE AUTO
        set_global_assignment -name TOP_LEVEL_ENTITY soma4b
        set_global_assignment -name VHDL_FILE "../src/Tut1_Proj2.vhd"
        set_global_assignment -name PROJECT_OUTPUT_DIRECTORY output_files

        puts "3/4 - Saving assignments"
        export_assignments
        puts "4/4 - Running Analysis & Synthesis"
        execute_module -tool map
    } detalhe]
    cd $anterior
    if {$falhou} {
        error "Automation failed: $detalhe"
    }
    puts "SUCCESS: Analysis & Synthesis completed for soma4b."
    puts "Project: [file join $pasta ${nome}.qpf]"
    puts "Report: [file join $pasta output_files ${nome}.map.rpt]"
}
criar_soma4b [file dirname [file normalize [info script]]]
