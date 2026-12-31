# VLSI Design Internship — Task 01: Specify Logic

## Deliverables
- `truth_table.csv` — complete 16-row truth table.
- `logic-specification.md` — Boolean equation, signal definitions, assumptions, constraints and limitations.
- `logic_controller.v` — synthesizable combinational Verilog module.
- `tb_logic_controller.v` — testbench that checks all 16 binary combinations.
- `validation-results.csv` — validation cases and evidence descriptions.
- `practice-data-original.csv`, `data-dictionary-original.csv`, `validation-template-original.csv` — preserved source inputs/templates.

## Tools and reproduction
The CSV files were inspected and processed with Python and pandas. The RTL and testbench are plain Verilog source files and can be opened in any text editor or HDL tool.

To run the HDL testbench with Icarus Verilog (if installed):
```bash
iverilog -g2012 -o logic_test logic_controller.v tb_logic_controller.v
vvp logic_test
```
Expected simulator result: `PASS: all 16 binary input combinations checked.` This is the expected result; the simulator has not been run as part of this package.

## Workflow
1. Preserve the original practice data and dictionary.
2. Confirm the four logic inputs are binary and retain the supplied field names.
3. Derive the equation from all 16 supplied records.
4. Generate the complete truth table.
5. Define invalid/missing-input handling without silently replacing values.
6. Provide RTL, testbench, and validation evidence.

## Assumptions and limitations
See `logic-specification.md`, especially the clock/reset assumptions. The task's supplied data has no clock input, so the implementation is combinational. Validation results are from a Boolean reference evaluation and data checks, not claimed simulator observations.
