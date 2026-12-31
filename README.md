# Task 01: Specify Logic — Digital Controller Truth Table & Validation Report

## 1. Overview
This submission completes **Task 01 (Specify Logic)** for the Swynex Technologies VLSI Design Internship (Curriculum V2). It documents the Boolean truth table, clock/reset assumptions, Verilog/ModelSim simulation verification, and reproducible workflow using the supplied synthetic dataset `practice-data.csv` and `data-dictionary.csv`.

## 2. Logic Specification & Clock/Reset Assumptions
- **Derived Boolean Expression:**
  `Y = (~reset) & enable & input_a & input_b`
  The output is asserted (`1`) only when `reset = 0`, `enable = 1`, `input_a = 1`, and `input_b = 1` (case `T08`). For all other 15 combinations, `output = 0`.
- **Clock Assumption:** Synchronous evaluation on the rising edge of the system clock (`posedge clk`). Inputs are assumed stable meeting setup and hold requirements before sampling.
- **Reset Assumption:** Active-high (`reset = 1`), highest priority override. Forces `output = 0` regardless of `enable`, `input_a`, or `input_b` (cases `T09`–`T16`).
- **Enable Assumption:** Active-high (`enable = 1`). When `enable = 0` and `reset = 0`, `output = 0` regardless of `input_a` and `input_b` (cases `T01`–`T04`).

## 3. Deliverables & Files
| File | Role | Description |
| :--- | :--- | :--- |
| `practice-data.csv` | Input (unmodified) | Original 16-row synthetic practice dataset (6 fields). |
| `data-dictionary.csv` | Input (unmodified) | Field definitions for `case_id`, `reset`, `enable`, `input_a`, `input_b`, `expected_output`. |
| `validation-template.csv` | Template (unmodified) | Original validation test template. |
| `digital_controller.v` | Design (Verilog) | RTL design implementing the digital controller logic. |
| `digital_controller_tb.v` | Testbench (Verilog) | Self-checking testbench testing `T01`–`T16` and unknown input (`input_a = 1'bx`). |
| `truth-table.csv` | Output | Full 16-row truth table with `observed_output`, `status`, and `notes`. |
| `validation-results.csv` | Output | Completed validation log covering normal, missing/unknown-input, constraint-violation, and reset-override cases. |
| `README.md` | Documentation | This report covering assumptions, tools, steps, and limitations. |

## 4. ModelSim Simulation Steps
1. Open ModelSim and change directory to this folder:
   `cd C:/Users/Aman/Desktop/SWYNEX-Specify-logic`
2. Compile design and testbench:
   `vlib work`
   `vlog digital_controller.v digital_controller_tb.v`
3. Simulate with full signal visibility:
   `vsim -voptargs=+acc work.digital_controller_tb`
   `add wave -r /*`
   `run -all`
4. Verify Transcript outputs `TOTAL PASSED: 16 / 16 | FAILED: 0` and waveform shows `y_out = 1` only at `T08`.

## 5. Limitations & Hygiene
- All input data is **synthetic**; no passwords, API keys, personal data, or confidential records are included.
- Timing parameters (setup/hold times, propagation delay, clock frequency) are not defined in the supplied CSV files and are treated as ideal single-cycle assumptions.