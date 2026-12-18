# Quartus II and ModelSim-Altera Tutorials

Adaptation of Professor Ney Calazans's VHDL simulation tutorials for Quartus II 13.1 and ModelSim-Altera.

## Contents

- Project 1: 1-bit half adder.
- Project 2: 4-bit adder.
- Project 3: D flip-flop with three architectures.

## Software and Configuration

- Quartus II 13.1 Web Edition.
- ModelSim-Altera Starter Edition 10.1d.
- Cyclone III device family.
- VHDL-93.
- Tcl scripting.

## Documentation

The accompanying tutorial report is written in Portuguese.

- [Quartus II and ModelSim-Altera Tutorial (PDF)](./Tutorial_Quartus_UFSC_Valentina_Ragnini.pdf)
- [VHDL source files and testbenches (ZIP)](./fontes.zip)

## Tcl Automation

The three tutorial projects were extended with Tcl scripts to automate project creation, configuration, analysis and synthesis in Quartus II, as well as functional simulation in ModelSim-Altera.

### Automated Projects

| Project | Description | Files |
|---------|-------------|-------|
| Project 1 | 1-bit half adder | [Source files and scripts](./automation/half_adder_tcl/) |
| Project 2 | 4-bit adder with two testbenches | [Source files and scripts](./automation/projeto2_tcl/) |
| Project 3 | D flip-flop with three architectures | [Source files and scripts](./automation/projeto3_tcl/) |

### Automation Features

- Automatic Quartus II project creation.
- Device family and top-level entity configuration.
- VHDL source file assignment.
- Automated Analysis & Synthesis.
- Automated VHDL compilation and simulation in ModelSim.
- Automatic waveform configuration and visualization.

Each project includes VHDL source files, testbenches, a Tcl script for Quartus II and simulation macros (.do) for ModelSim-Altera.

For detailed execution instructions, see the [Tcl Automation Guide](./automation/README.md).

## Credits

Adaptation, Tcl automation and documentation: Valentina Ragnini — undergraduate research project at UFSC.

Original teaching materials: Professor Ney Calazans.
