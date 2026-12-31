# Logic Specification — VLSI Design Internship, Task 01

## 1. Objective
Specify the output logic of the fictional practice digital controller using the supplied practice dataset.

## 2. Inputs and output
| Signal / field | Direction | Allowed values | Meaning |
|---|---|---|---|
| reset | Input | 0 or 1 | Active-high reset control |
| enable | Input | 0 or 1 | Enables the output condition |
| input_a | Input | 0 or 1 | Data/control input A |
| input_b | Input | 0 or 1 | Data/control input B |
| output_y | Output | 0 or 1 | Specified controller output |

`case_id` is a synthetic text identifier. `expected_output` is the supplied expected result in the source CSV.

## 3. Boolean equation
`output_y = NOT(reset) AND enable AND input_a AND input_b`

Equivalent Verilog expression: `(~reset) & enable & input_a & input_b`.

## 4. Truth table
See `truth_table.csv` for all 16 combinations of the four binary inputs.

## 5. Clock and reset assumptions
- The supplied task data has no clock field and describes a combinational truth-table task.
- Therefore, the submitted RTL is combinational and has no clock input or state.
- `reset` is interpreted as active-high and has highest logical priority: when `reset=1`, output is 0 regardless of the other inputs.
- If a later implementation requires a registered output, a rising-edge clock and synchronous active-high reset are proposed as an additional design choice; this behavior is not specified or tested by the supplied data.

## 6. Input constraints and missing values
- `reset`, `enable`, `input_a`, and `input_b` must each be binary (0 or 1).
- Missing values are not replaced with zero. Reject a record with a missing required input.
- A non-binary value such as `input_a=2` is invalid and must be rejected before applying the Boolean equation.
- `case_id` is retained as text; the source field names and units are preserved.

## 7. Validation
See `validation-results.csv`. It includes a normal case, reset-priority case, a missing-input case, and a constraint-violation case.
The expected/observed values in that CSV are results of the documented Boolean reference evaluation and input-domain checks. They are not claimed to be output from a simulator run. `tb_logic_controller.v` is provided to verify all 16 binary combinations in a Verilog simulator.

## 8. Limitations
- The task brief does not define a clocked/registered interface, timing constraints, propagation delays, or physical implementation.
- The supplied dataset only contains binary input values and does not define how a physical system should handle invalid electrical levels.
- No HDL simulator was available in the preparation environment; the Verilog testbench is included but has not been simulator-executed here.
