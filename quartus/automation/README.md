# Tcl automation for Quartus II and ModelSim-Altera

These scripts automate the [three Quartus tutorials](../README.md). Each folder includes the VHDL design, its testbenches, a Quartus project script and one ModelSim macro per testbench.

| Project | Folder | ModelSim macro | What to check |
| --- | --- | --- | --- |
| 1. Half adder | [half_adder_tcl](half_adder_tcl/) | `simulate.do` · 40 ns | All four input pairs. For 1 + 1, the sum is 0 and the carry is 1. |
| 2. Four-bit adder | [projeto2_tcl](projeto2_tcl/) | `simulate_tb1.do` · 40 ns | Four examples. The output is four bits wide, so 9 + 8 produces 1. |
| 2. Four-bit adder | [projeto2_tcl](projeto2_tcl/) | `simulate_tb2.do` · 2560 ns | All 256 input pairs. The result is the sum modulo 16. |
| 3. D flip-flop | [projeto3_tcl](projeto3_tcl/) | `simulate_tb1.do` · 80 ns | Flat logic equations. |
| 3. D flip-flop | [projeto3_tcl](projeto3_tcl/) | `simulate_tb2.do` · 80 ns | Six three-input NAND gates under UUT. |
| 3. D flip-flop | [projeto3_tcl](projeto3_tcl/) | `simulate_tb3.do` · 80 ns | Three latches under UUT. |

**Environment:** Quartus II 13.1 Web Edition, Cyclone III, ModelSim-Altera Starter Edition 10.1d and VHDL-93.

## 1. Create a project in Quartus II

Download or clone the repository and keep each `src` folder next to its scripts. The examples assume the repository is at `C:/fpga/tutorials`. Change that path to match your computer.

Close any open project with **File > Close Project**. Open **View > Utility Windows > Tcl Console** and enter these lines one at a time for Project 1:

```tcl
cd {C:/fpga/tutorials/quartus/automation/half_adder_tcl}
source create_project.tcl
```

For Projects 2 and 3, replace the last folder name with `projeto2_tcl` or `projeto3_tcl`. The script sets the device family, top-level entity and design files, saves the settings and runs **Analysis & Synthesis**. Check **Compilation Report > Flow Summary**. The script stops before fitting or programming a board.

Project 1 creates `halfadd_tcl/` and refuses to overwrite it. To repeat the run, use a fresh copy of the source folder. Projects 2 and 3 create the next available `teste_01/`, `teste_02/` and so on.

Project 3 defaults to `codeonly_arch`. To synthesize another architecture, run `set arquitetura_proj3 nand3i_arch` or `set arquitetura_proj3 latch_arch` immediately before `source create_project.tcl`. This choice applies to one run. The simulation macros select their own architectures independently.

## 2. Run a testbench in ModelSim

In **Transcript**, enter the project directory and run one macro from the table. For example, to run the half adder:

```tcl
cd {C:/fpga/tutorials/quartus/automation/half_adder_tcl}
do simulate.do
```

Each macro changes to a separate simulation folder, compiles the VHDL files into the work library, loads the testbench and displays signals in **Wave**. To switch tests, unload the active simulation before changing folders. For example, to switch to Project 3, TB2:

```tcl
quit -sim
cd {C:/fpga/tutorials/quartus/automation/projeto3_tcl}
do simulate_tb2.do
```

Compare the waveforms with the table. These macros display results for inspection; they do not automatically grade the outputs. In all three flip-flop tests, D falls at 60 ns and Q stays high until the rising clock edge at 65 ns.

## Documentation

The following reports describe the automation procedures, Tcl scripts, simulation results and waveform analysis for each project.

All reports are written in Portuguese.

| Project | Documentation |
|---------|---------------|
| Project 1 — Half Adder | [View PDF](./docs/project_1_half_adder.pdf) |
| Project 2 — 4-bit Adder | [View PDF](./docs/project_2_four_bit_adder.pdf) |
| Project 3 — D Flip-Flop | [View PDF](./docs/project_3_d_flip_flop.pdf) |


## Credits

VHDL teaching examples by Professor Ney Calazans. Quartus II and ModelSim-Altera tutorial adaptation: Valentina Ragnini. Project 3 uses the same stimuli as TB1 in the two additional testbenches to compare the three architectures.
