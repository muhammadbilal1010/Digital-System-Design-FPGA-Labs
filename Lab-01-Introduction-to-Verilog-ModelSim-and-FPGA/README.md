# Lab 01 — Introduction to Verilog, ModelSim, Xilinx ISE and FPGA

**Course:** Digital System Design (EEE-344) · **Muhammad Bilal (FA23-BCE-061)** · Code is kept as submitted; the original report is in `docs/`.

**Date:** 18 February 2026 · **Tools:** ModelSim, Xilinx ISE, Digilent Nexys2 FPGA board

## Objective
Learn the full Verilog flow — writing a design, simulating it in ModelSim, and implementing it on real FPGA hardware with Xilinx ISE — and compare gate-level, dataflow and behavioural modelling of the same logic.

## Tasks
1. **Pre-lab:** gate-level full adder implemented on the FPGA, with truth table, gate diagram and pin assignment (A=K18, B=H18, C=G18, CARRY=J14, SUM=J15).
2. **In-lab:** the function `F = X + X'Y + YZ` written three ways — gate-level, dataflow and behavioural — simulated in ModelSim, with gate diagram and truth table in the report.
3. **Post-lab:** binary-to-BCD converter (10-bit input, hundreds/tens/ones) using the shift-and-add-3 (double-dabble) method, checked by stimulus.

## Modules
| File | Module | Description |
|---|---|---|
| `rtl/my_full_adder.v` | `my_full_adder` | Gate-level full adder for the FPGA (ISE project) |
| `rtl/half_adder.v` / `rtl/full_adder.v` | `half_adder`, `full_adder` | Structural building blocks, reused in Lab 02 |
| `rtl/inlab_task1.v` | `bolean_expression` | Boolean function, gate-level |
| `rtl/dataflow_task1.v` | `dataflow_bolean_expression` | Same function, dataflow (`assign`) |
| `rtl/behaviour_task1.v` | `behavior_bolean_expression` | Same function, behavioural (`always @(*)`) |
| `rtl/postlab1_task1.v` | `bcd_converter` | 10-bit binary to 3 BCD digits |
| `sim/tb_*.v` | — | Testbenches sweeping all 8 input combinations / BCD vectors 106, 999, 1023 |
| `constraints/my_full_adder.ucf` | — | Nexys2 pin constraints |

## How to simulate (ModelSim)
```tcl
vlib work
vlog rtl/*.v sim/tb_inlab_task1.v
vsim work.tb_bolean_expression
add wave *
run -all
```
Swap in `sim/tb_postlab1_task1.v` / `work.tb_bcd_converter` for the BCD converter. For hardware, create an ISE project with `rtl/my_full_adder.v` as top, add `constraints/my_full_adder.ucf`, then Synthesize → Implement → Generate Programming File.

## Results (from the report)
All three modelling styles were simulated and their waveforms compared; the full adder was implemented on the Nexys2 board with the pin assignment above and an output observed on the board; the BCD converter was checked by stimulus in ModelSim. The report's critical analysis notes the main learning was Verilog syntax, the difference between the three modelling styles, waveform debugging, and how a simulated design becomes hardware. No resource-utilisation figures are stated in the report, so none are claimed here.

![Full adder on the Nexys2 board](images/full-adder-on-nexys2-board.png)
![Boolean function waveform](images/boolean-function-waveform.png)
![BCD converter waveform](images/bcd-converter-waveform.png)

## Notes on the as-submitted code
Kept exactly as written for the lab. Known issues a reader should know: in all three Boolean models the `X'Y` term is wired as `~X & X` instead of `~X & Y`, so the circuit actually implements `F = X | (Y & Z)`; the dataflow/behavioural testbenches instantiate the gate-level module; `tb_half_adder.v` monitors undeclared `S`/`C` (should be `Sum`/`Carry`) and does not elaborate as-is; and the BCD testbench includes 1023, beyond the 3-digit (999) range. Everything else compiles cleanly with Icarus Verilog.
