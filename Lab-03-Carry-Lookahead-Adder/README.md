# Lab 03 — Carry Lookahead Adder

**Course:** Digital System Design (EEE-344) · **Muhammad Bilal (FA23-BCE-061)** · Code is kept as submitted; the original report is in `docs/`.

**Date:** 3 March 2026 · **Tools:** ModelSim, Xilinx ISE / FPGA

## Objective
Break the ripple-carry speed limit by generating carries in parallel from propagate/generate logic, and compare carry lookahead with ripple carry.

## Tasks
1. 4-bit carry lookahead adder for two numbers, on FPGA, implementing the expanded carry equations `C1 = G0 + P0C0` … `C4 = G3 + P3G2 + P3P2G1 + P3P2P1G0 + P3P2P1P0C0`.
2. 16-bit carry lookahead adder, and a written comparison with a 16-bit ripple carry adder.

## Modules
| File | Module | Description |
|---|---|---|
| `rtl/carry_look_ahead_adder.v` | `carry_look_ahead_adder` | 4-bit CLA, fully expanded lookahead equations (ISE copy, with comments) |
| `rtl/carry_look_ahead_16bit.v` | `carry_look_ahead_16bit` | 16-bit version: `p = x^y`, `g = x&y`, generate loop for the carry recurrence |
| `sim/tb_carry_look_ahead_adder.v` | — | 1+2, 3+5, 3+5 with `cin=1` |
| `sim/tb_carry_look_ahead_16bit.v` | — | `0x0001+0x0001`, `0x00FF+0x0001`, `0x0F0F+0x00F0` |

## How to simulate (ModelSim)
```tcl
vlib work
vlog rtl/*.v sim/tb_carry_look_ahead_adder.v
vsim work.carry_look_ahead_adder_tb
add wave *
run -all
```
Use `sim/tb_carry_look_ahead_16bit.v` / `work.tb_carry_look_ahead_16bit` for the 16-bit design. The 4-bit module was also taken into Xilinx ISE for the FPGA task; no UCF survived in the project folder, so pins would need reassigning.

## Results (from the report)
Both adders were coded and their output waveforms captured. The report's comparison: ripple carry and CLA give the same arithmetic results, but ripple carry propagates sequentially and slows as bits grow while staying simple and small, whereas CLA generates carries in parallel from propagate/generate logic — much faster at larger widths, at the cost of more complex circuitry and hardware. No measured delay or resource figures are stated, so none are claimed here.

![4-bit CLA waveform](images/cla-4bit-waveform.jpg)
![16-bit CLA waveform](images/cla-16bit-waveform.jpg)
![4-bit CLA code](images/cla-4bit-code.jpg)

## Notes on the as-submitted code
The 4-bit design is a true expanded lookahead; the 16-bit version expresses the carry as the recurrence `c[i+1] = g[i] | (p[i] & c[i])` in a generate loop rather than expanded/grouped lookahead, so a synthesiser may not realise the full CLA speed-up. All files compile together with Icarus Verilog.
