# Run in the Quartus II Tcl Console using source.
# Creates a separate project and runs Analysis & Synthesis.
# Project commands are already provided by project_ui in the Quartus GUI.
load_package flow

proc create_half_adder_project {script_dir} {
    set project_name "halfadd_tcl"
    set build_dir [file join $script_dir $project_name]
    set source_file [file join $script_dir src halfadd.vhd]

    if {[is_project_open]} {
        error "Close the current project with File > Close Project, then run this script again."
    }
    if {![file isfile $source_file]} {
        error "VHDL source not found: $source_file. Check the src directory."
    }
    if {[file exists $build_dir]} {
        error "Output directory already exists: $build_dir. Use a fresh extracted copy, or change project_name in this script."
    }

    set previous_dir [pwd]
    file mkdir $build_dir
    cd $build_dir
    set failed [catch {
        puts "STEP 1/4: Creating project $project_name"
        project_new $project_name

        puts "STEP 2/4: Applying project settings"
        set_global_assignment -name FAMILY "Cyclone III"
        set_global_assignment -name DEVICE AUTO
        set_global_assignment -name TOP_LEVEL_ENTITY halfadd
        set_global_assignment -name VHDL_FILE "../src/halfadd.vhd"
        set_global_assignment -name PROJECT_OUTPUT_DIRECTORY output_files

        puts "STEP 3/4: Saving assignments"
        export_assignments

        puts "STEP 4/4: Running Analysis & Synthesis"
        execute_module -tool map

        puts "SUCCESS: Analysis & Synthesis completed."
        puts "Project file: [file join $build_dir ${project_name}.qpf]"
        puts "Synthesis report: [file join $build_dir output_files ${project_name}.map.rpt]"
    } message]
    cd $previous_dir
    if {$failed} {
        error "Automation stopped: $message"
    }
    # Keep the new project open for inspection in the Quartus GUI.
}

create_half_adder_project [file dirname [file normalize [info script]]]
