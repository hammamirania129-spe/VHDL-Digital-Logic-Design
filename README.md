# VHDL DIGITAL LOGIC DESIGN

Combinational digital logic design and simulation using VHDL, ModelSim and EDA Playground (GHDL 5.1.1 / EPWave).

## 01 — Logic gates

Seven basic gates: NOT, OR, AND, NOR, NAND, XOR and XNOR. The testbench applies all four binary input combinations for 10 ns each (40 ns total).

![ModelSim logic gates](simulations/modelsim/logic-gates.png)

![EPWave logic gates](simulations/epwave/logic-gates.png)

## 02 — Logic functions

- Y1 = (A AND NOT B) OR (NOT A AND C)
- Y2 = (NOT A AND NOT B) OR (A AND B), equivalent to XNOR for binary inputs.
- Y3 = (A AND NOT B) OR (A AND B), equivalent to A for binary inputs.

The testbench applies all eight binary input combinations for 10 ns each (80 ns total).

![ModelSim logic functions](simulations/modelsim/logic-functions.png)

![EPWave logic functions](simulations/epwave/logic-functions.png)

## Running the simulations

### ModelSim
Open a simulator transcript in the relevant lab directory and run `do simulate.do`. Alternatively, create a project, compile the design before its testbench, start the testbench simulation, add signals to Wave and run all.

### GHDL
From the relevant lab directory, run the following commands for the gates example:

```sh
ghdl -a --std=08 portes.vhd tb_portes.vhd
ghdl -e --std=08 tb_portes
ghdl -r --std=08 tb_portes --stop-time=40ns --vcd=gates.vcd
```

For logic functions, replace the file and entity names with `fonctions.vhd`, `tb_fonctions.vhd` and `tb_fonctions`, and use `--stop-time=80ns --vcd=functions.vcd`.

### EDA Playground
Select VHDL and GHDL, paste the design and testbench into their respective panes, set the top entity to the testbench name (or rename it consistently to `testbench` if required), enable Open EPWave, run and add the signals.

## Validation and scope

The original lab report documents matching ModelSim and EPWave waveforms. The images here are extracted from that report. The source files are transcribed from the report; missing testbench combinations and context clauses were completed, and ModelSim scripts were added. The packaged files have not been recompiled or simulated in this environment. This is a simulation project, not a physical FPGA implementation.

## Author

Rania Hammami
