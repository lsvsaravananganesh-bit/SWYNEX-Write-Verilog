# Validation procedure

The supplied template is preserved in this folder with its original column names and three requested scenarios. The results file intentionally leaves observations and pass/fail pending until a real simulator run is completed.

## Required checks
- Normal: T08 should produce 1.
- Missing/unknown: input_a=X should propagate X to output_y.
- Constraint violation: input_a=Z violates the documented binary input constraint and should result in X in four-state simulation.
- Dataset replay: the testbench replays all 16 supplied records.

## Evidence to add after simulation
Create an `evidence/` folder in the repository and add:
1. A readable simulator console transcript showing all test outcomes and final totals.
2. A waveform screenshot showing the normal, missing-input and constraint-violation intervals.
3. Update `validation/validation-results.csv` with observed values and PASS/FAIL only after checking the actual run.

Do not fabricate logs, waveforms, or observed results.
