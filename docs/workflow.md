# Original-to-output workflow

1. **Input inspection:** Read the original 16-row practice CSV and the field dictionary. The dataset contains four one-bit signals and one expected output, identified by case ID.
2. **Preservation:** Keep the original CSV unchanged and create a separate working copy.
3. **Specification reconstruction:** Compare each row. The output is asserted only for T08, yielding `output_y = (~reset) & enable & input_a & input_b`.
4. **RTL implementation:** Express the Boolean equation using a continuous assignment in a synthesizable Verilog module.
5. **Verification preparation:** Create a self-checking testbench that replays all 16 source records and checks unknown and out-of-constraint input values.
6. **Simulation and evidence:** Run the testbench in Vivado or Icarus Verilog, inspect actual expected/observed values, save the console transcript and waveform, then complete the validation results CSV.

The simulator/evidence stage is intentionally marked incomplete until the user runs it locally.
