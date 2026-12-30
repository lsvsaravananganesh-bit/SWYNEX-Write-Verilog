# Logic and assumptions

## Inferred Boolean equation
`output_y = (~reset) & enable & input_a & input_b`

The supplied 16 records assert the output only for T08 (0,1,1,1). All records with reset=1 expect output 0, supporting an active-high reset interpretation.

## Truth table
| reset | enable | input_a | input_b | output_y |
|---:|---:|---:|---:|---:|
| 0 | 0 | X | X | 0 |
| 0 | 1 | 0 | X | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |
| 1 | X | X | X | 0 |

Here X in the table means “don't care” for that row, not a missing value in the CSV.

## Assumptions
- All normal inputs are one-bit binary signals.
- Reset is active-high, inferred from the supplied examples.
- No clock field is supplied, so this implementation is combinational.
- An X value in simulation represents an unknown/undefined input and is not replaced with zero.
- No additional timing, arithmetic, or physical constraints were specified; none are invented.
