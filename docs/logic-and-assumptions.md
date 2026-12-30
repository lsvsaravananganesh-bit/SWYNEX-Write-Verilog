# Logic and assumptions

## 1. Reconstructed baseline
The Task 02 learning guide says to continue from the preceding task output, or reconstruct a baseline from the supplied input if that output is unavailable. This repository records the reconstructed baseline from the supplied 16-row practice dataset.

## 2. Boolean equation
`output_y = (~reset) & enable & input_a & input_b`

Only T08 (reset=0, enable=1, input_a=1, input_b=1) expects output 1. The other 15 records expect 0. Every record with reset=1 expects 0, so reset is interpreted as active-high.

## 3. Truth table
| reset | enable | input_a | input_b | output_y |
|---:|---:|---:|---:|---:|
| 0 | 0 | X | X | 0 |
| 0 | 1 | 0 | X | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |
| 1 | X | X | X | 0 |

In this table, X means “don't care” for the listed binary input combinations. It does not mean a missing CSV value.

## 4. Interface and assumptions
- Inputs: `reset`, `enable`, `input_a`, and `input_b`; each is a one-bit signal.
- Output: `output_y`; one bit.
- Normal operating inputs are binary 0 or 1.
- Reset is active-high and dominant: reset=1 forces output_y=0.
- Enable is active-high.
- No clock field is present in the supplied six-column dataset. Therefore, this task's RTL is combinational. A clocked/register implementation is not invented.
- Missing or unknown values are represented by Verilog X during simulation and are not silently replaced with zero.
- A Z value is used only as a deliberately invalid testbench stimulus to violate the documented binary-input constraint. It is not part of the supplied dataset.

## 5. Validation scenarios
1. Normal case: T08, expected output 1.
2. Missing/unknown input: input_a=X while reset=0, enable=1, input_b=1; expected output X.
3. Constraint violation: input_a=Z while the other inputs enable the path; expected output X due to four-state bitwise logic.

Expected and observed values must be confirmed by running the testbench. The repository marks these as pending until a simulator transcript is captured.
