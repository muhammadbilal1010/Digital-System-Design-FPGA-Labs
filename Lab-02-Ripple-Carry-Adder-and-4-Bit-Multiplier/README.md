# Lab 02 — Verilog Verification: Ripple Carry Adder and 4-Bit Multiplier

**Course:** Digital System Design (EEE-344) · **Muhammad Bilal (FA23-BCE-061)** · Code is kept as submitted; the original report is in `docs/`.

**Date:** 25 February 2026 · **Tools:** ModelSim (Simulink/ModelSim co-simulation intended)

## Objective
Design and verify arithmetic circuits — a BCD converter, a 4-bit ripple carry adder and a gate-level 4-bit multiplier. The lab was set as Simulink/ModelSim co-simulation; the report states plainly that the co-simulation software did not work, so verification was done in ModelSim.

## Tasks
1. BCD converter in ModelSim, checked by stimulus (carried over from Lab 01).
2. 4-bit binary ripple carry adder.
3. 4-bit gate-level multiplier.

## Modules
| File | Module | Description |
|---|---|---|
| `rtl/postlab1_task1.v` | `bcd_converter` | 10-bit binary to hundreds/tens/ones (shift-and-add-3) |
| `rtl/half_adder.v`, `rtl/full_adder.v` | `half_adder`, `full_adder` | Structural adder cells |
| `rtl/4_bit_adder.v` | `four_bit_adder` | 4 full adders chained; `Cin` also XORs `B`, giving add/subtract, with overflow `V = Carry[2] ^ Cout` |
| `rtl/four_bit_multiplier.v` | `multiplier_4bit` | 16 AND partial products summed in three full-adder stages, 8-bit product |
| `sim/tb_four_bit_adder.v` | — | 15+10, 8+5, and `Cin=1` cases 13/9, 10/9 |
| `sim/tb_four_bit_multiplier.v` | — | 0×0, 1×3, 5×2, 15×15, 10×5 |

## How to simulate (ModelSim)
```tcl
vlib work
vlog rtl/*.v sim/tb_four_bit_adder.v
vsim work.tb_four_bit_adder
add wave *
run -all
```
Use `sim/tb_four_bit_multiplier.v` / `work.tb_multiplier_4bit` for the multiplier.

## Results (from the report)
Code and output waveforms for all three tasks are in the report (plus a standalone ripple-carry task sheet in `docs/`). The critical analysis records moving from theory to practice: applying inputs, checking outputs in ModelSim, and verifying digital circuits as preparation for more complex designs. No timing or resource figures are stated, so none are claimed here.

![Ripple carry adder waveform](images/ripple-carry-adder-waveform.png)
![4-bit multiplier waveform](images/four-bit-multiplier-waveform.png)
![BCD converter waveform](images/bcd-converter-waveform.png)

## Notes on the as-submitted code
Kept exactly as written. In `multiplier_4bit` each adder stage shares a single carry net (`c`, `c2`, `c3`) driven by several full adders instead of a carry chain, so larger products are not reliable even though the small report vectors look right; the adder's `Cin` doubles as a subtract control, which is why the `Cin=1` vectors subtract. All files compile together with Icarus Verilog.
