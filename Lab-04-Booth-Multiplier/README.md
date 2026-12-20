# Lab 04 — Booth Multiplier

**Course:** Digital System Design (EEE-344) · **Muhammad Bilal (FA23-BCE-061)** · Code is kept as submitted; the original report is in `docs/`.

**Date:** 25 March 2026 · **Tools:** ModelSim, Xilinx ISE

## Objective
Implement Booth's multiplication algorithm in Verilog — two-bit recoding of the multiplier, add/subtract the multiplicand, arithmetic right shift — and compare it with a plain binary (shift-and-add) multiplier, especially for signed numbers.

## Tasks
1. Booth multiplier circuit for two numbers in Verilog (4-bit), with waveform.
2. Compare an 8-bit Booth multiplier with an 8-bit binary multiplier.

## Modules
| File | Module | Description |
|---|---|---|
| `rtl/booth_4bit.v` | `booth_4bit` | 4-bit Booth, accumulator/Q/Q-1 registers, 4 iterations (ModelSim version) |
| `rtl/fpga/booth_4bit.v` | `booth_4bit` | Xilinx ISE version of the same module, with `signed` ports — compile separately from the ModelSim copy |
| `rtl/booth_8bit_multiplier.v` | `booth_8bit_multiplier` | Signed 8-bit Booth, 16-bit product |
| `rtl/binary_8bit_multiplier.v` | `binary_8bit_multiplier` | 8-bit shift-and-add: one addition per `1` bit in the multiplier |
| `sim/tb_booth_4bit.v` | — | 3×2, 5×3, −3×2 |
| `sim/tb_booth_multiplier_ise.v` | — | ISE test fixture: 3×2, 5×3, −3×2, 3×−2, −3×−2 |

## How to simulate (ModelSim)
```tcl
vlib work
vlog rtl/booth_4bit.v rtl/booth_8bit_multiplier.v rtl/binary_8bit_multiplier.v sim/tb_booth_4bit.v
vsim work.tb_booth_4bit
add wave *
run -all
```
For the FPGA version, compile `rtl/fpga/booth_4bit.v` with `sim/tb_booth_multiplier_ise.v` instead (same module name). No pin constraints survived — the ISE project's UCF was empty — so pins would need assigning before programming a board. No testbench for the 8-bit pair was in the project; they are compared in the report.

## Results (from the report)
The 4-bit waveform shows 3×2 = 6, 5×3 = 15 and −3×2 = −6 (`11111010`), i.e. signed operands handled directly. The report's comparison: Booth reduces operations by encoding the multiplier and skipping consecutive 1s, handles signed numbers naturally with less extra logic, and uses slightly more control logic but fewer additions; the binary multiplier does a fixed addition per `1` bit, needs extra circuitry for negatives, and has constant but often slower signed performance. No measured timing/resource figures are stated, so none are claimed here.

![4-bit Booth waveform](images/booth-4bit-waveform.jpg)
![8-bit Booth code](images/booth-8bit-code.jpg)
![8-bit binary multiplier code](images/binary-8bit-multiplier-code.jpg)

## Notes on the as-submitted code
Combinational `always @(*)` loops, so the whole multiplication unrolls in one evaluation rather than one step per clock; the accumulator is the same width as the operands, so the most-negative multiplicand edge case is not protected. Both the ModelSim and ISE sets compile with Icarus Verilog (separately, as above).
