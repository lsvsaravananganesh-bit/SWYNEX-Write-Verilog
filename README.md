# SWYNEX VLSI Design Internship — Task 02: Write Verilog

## Objective
Implement a small synthesizable digital controller from the supplied fictional practice dataset.

## Input files and original-to-output workflow
1. Read `data/practice-data-original.csv` and `data/data-dictionary.csv`.
2. Preserve the original input unchanged.
3. Create/use `data/practice-data-working.csv` as a separate working copy. It retains the same six fields and 16 records.
4. Derive the Boolean expression from the expected outputs; see `docs/logic-and-assumptions.md`.
5. Implement the synthesizable module in `rtl/digital_controller.v`.
6. Verify all 16 supplied rows and the two additional edge-condition checks using `tb/tb_digital_controller.v`.
7. Record real observed results and attach the simulator transcript/waveform in the validation evidence after running the simulation.

## Derived logic
`output_y = (~reset) & enable & input_a & input_b`

The output is 1 only for T08 (reset=0, enable=1, input_a=1, input_b=1). Reset is interpreted as active-high because every supplied row with reset=1 expects output 0. No clock is supplied in the dataset, so the RTL is combinational.

## Repository structure
- `rtl/digital_controller.v` — synthesizable Verilog RTL.
- `tb/tb_digital_controller.v` — self-checking testbench: 16 supplied records + missing-input and constraint-violation checks.
- `data/practice-data-original.csv` — original 16-row input.
- `data/practice-data-working.csv` — separate unchanged working copy.
- `data/data-dictionary.csv` — supplied field names and meanings.
- `validation/validation-template.csv` — supplied validation-template structure (same headings and three scenario rows).
- `validation/validation-results.csv` — expected results and pending observed results; do not mark as passed before running a simulator.
- `docs/logic-and-assumptions.md` — equation, truth table, assumptions and validation scenarios.

## Run with Icarus Verilog
From the repository root:

```bash
iverilog -g2012 -o sim.out rtl/digital_controller.v tb/tb_digital_controller.v
vvp sim.out
```

Expected summary if the testbench passes: `TOTAL PASS=18 FAIL=0`. This is an expected testbench outcome, not a claimed simulation result.

## Run with Xilinx Vivado
1. Create an RTL project.
2. Add `rtl/digital_controller.v` as a design source.
3. Add `tb/tb_digital_controller.v` as a simulation source.
4. Set `tb_digital_controller` as the simulation top.
5. Run **Run Simulation → Run Behavioral Simulation**.
6. Check the Tcl console for each PASS/FAIL line and the final summary.
7. Save a waveform screenshot and the console transcript under `evidence/` (create the folder) and update `validation/validation-results.csv` with the actual observed values.

## Validation honesty
The 16 dataset cases have been checked against the Boolean expression during preparation. The two four-state edge checks are included in the testbench. **No simulator execution or waveform capture is claimed by this repository update.** The observed-result, pass/fail and evidence fields remain pending until you run Vivado or Icarus Verilog.

## Assumptions and limitations
- Normal inputs are one-bit binary values.
- Reset is active-high; enable is active-high.
- No clock, timing constraints, target FPGA, or physical implementation requirements are specified in the supplied Task 02 inputs.
- The Z stimulus is an extra synthetic constraint-violation check, not a row from the original dataset.
- This repository addresses Task 02 (Write Verilog); SWYNEX lists simulation and timing documentation as later tasks.
- Only fictional practice data is used. No credentials or personal information are included.
