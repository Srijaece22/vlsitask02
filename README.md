# Task 02 - Write Verilog

All data is synthetic (practice-data.csv, fictional practice case).

## What it does
`and_gate_ctrl` is a small synthesizable combinational module:
`out = ~reset & enable & input_a & input_b`
Rule derived from practice-data.csv: output is 1 only in case T08 (reset=0, enable=1, input_a=1, input_b=1); all other 15 cases expect 0.

## Ports (field names from data-dictionary.csv)
| Port | Dir | Meaning |
|---|---|---|
| reset | in | active-high; overrides everything |
| enable | in | must be 1 for output to be 1 |
| input_a | in | data input |
| input_b | in | data input |
| out | out | result (matches expected_output) |

## Assumptions
- Purely combinational: no clock, no stored state.
- reset is active-high and has priority over enable.
- A missing/undriven input is not silently replaced; it propagates as x.

## Tools
Icarus Verilog 12.0 (iverilog + vvp).

## How to reproduce
```
iverilog -o sim and_gate_ctrl.v tb_and_gate_ctrl.v
vvp sim > sim_log.txt
```

## Workflow (original -> output)
practice-data.csv (original input, unchanged) -> and_gate_ctrl.v + tb_and_gate_ctrl.v -> sim_log.txt -> validation-template.csv

## Validation summary
- 16/16 rows of practice-data.csv match expected_output (T01-T16 in sim_log.txt, 0 errors).
- Three validation cases recorded in validation-template.csv (normal, missing input, constraint violation). All observed results come from sim_log.txt.

## Limitations
- No timing, clock or reset-synchronisation behaviour is modelled.
- No synthesis tool was run; the module uses only a continuous assign, so it is synthesizable by construction but not tool-verified.
- No screenshot included: sim_log.txt is the text evidence. Add a terminal screenshot of the simulation run if your reviewer wants one.
