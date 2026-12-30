# SWYNEX VLSI Design Internship — Task 02: Write Verilog

## Objective
Implement a small synthesizable digital logic controller from the supplied practice dataset.

## Dataset and workflow
- `data/practice-data-original.csv`: preserved original 16-row dataset.
- `data/practice-data-working.csv`: unchanged working copy.
- `data/data-dictionary.csv`: field definitions.
- The dataset fields are `case_id`, `reset`, `enable`, `input_a`, `input_b`, and `expected_output`.

## Logic inference
The output is 1 only for T08: reset=0, enable=1, input_a=1, input_b=1.
Boolean equation:

`output_y = (~reset) & enable & input_a & input_b`

Reset is treated as active-high because all supplied records with reset=1 expect output 0. No clock is present in the supplied fields, so the RTL is combinational; no sequential behavior is invented.

## Project files
- `rtl/digital_controller.v` — synthesizable RTL module.
- `tb/tb_digital_controller.v` — testbench for all 16 supplied records plus an unknown-input case.
- `data/` — source dataset and field dictionary.
- `validation/` — validation matrix and reusable template.
- `docs/logic-and-assumptions.md` — Boolean equation, truth table, assumptions.

## Run with Icarus Verilog
```bash
iverilog -g2012 -o sim.out rtl/digital_controller.v tb/tb_digital_controller.v
vvp sim.out
```

## Run with Vivado
1. Create an RTL project.
2. Add `rtl/digital_controller.v` as a design source.
3. Add `tb/tb_digital_controller.v` as a simulation source.
4. Set `tb_digital_controller` as simulation top.
5. Run Behavioral Simulation and inspect the PASS/FAIL messages.

Expected testbench summary: 17 PASS, 0 FAIL. This is the expected result from the included checks, not a claimed simulator transcript.

## Validation status
The Boolean expression has been checked against the supplied 16 rows: T08 evaluates to 1 and the other 15 rows evaluate to 0. The testbench includes a four-state unknown-input test.

**Important:** The simulator was not run while preparing this repository update. Run the testbench and capture actual console output or waveform evidence before submission. The CSV status values are explicitly marked logic-reviewed, simulator run required.

## Reproducibility and limitations
The project uses plain Verilog, CSV, and Markdown. It requires no external libraries or credentials. The task data does not specify clocking, timing constraints, or physical implementation targets, so these have not been assumed.
