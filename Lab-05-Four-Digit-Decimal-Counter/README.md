# Lab 05 — Four-Digit Decimal Counter on Nexys2

**Digital System Design (EEE-344)** · Muhammad Bilal · FA23-BCE-061 · 31 March 2026
Submitted to Sir Bilal Qassim. Full report: [docs/Lab-05_Report_Muhammad-Bilal_FA23-BCE-061.pdf](docs/Lab-05_Report_Muhammad-Bilal_FA23-BCE-061.pdf)

## Objective

Design and implement a four-digit decimal counter for the Nexys2 FPGA board: a
parameterized up/down counter whose binary count is split into decimal digits and
shown on the multiplexed common-anode 7-segment display.

## Tasks (from the report)

- **Pre-lab:** Verilog BCD to 7-segment (common anode) decoder, worked out from a
  handwritten truth table.
- **In-lab 1:** Parameterized behavioural up/down counter with terminal count,
  enable and reset.
- **In-lab 2:** Binary-to-display modules that multiplex between segment data and
  the digit being driven.
- **In-lab 3:** Join all modules with their parameters to implement the counter on
  the FPGA and display the result on the 7-segment display.

## Design

| File | Module | Role |
|---|---|---|
| `rtl/bcd_to_7segment.v` | `bcd_to_7seg` | Common-anode BCD decoder (segments a–g, active low; `E` for invalid BCD) |
| `rtl/updown_counter.v` | `updown_counter` | 14-bit counter, `MAX = 9999`, enable, async reset, up/down select, terminal-count pulse on wrap (9999→0 up, 0→9999 down) |
| `rtl/bin_to_digits.v` | `bin_to_digits` | Splits the binary count into thousands/hundreds/tens/ones with `/` and `%` |
| `rtl/display_controller.v` | `display_controller` | Time-multiplexes the four digits: a free-running refresh counter steps a 2-bit select, driving one active-low anode (`an`) and the decoded segments at a time |
| `rtl/clock_divider.v` | `clock_divider` | Divides the board clock down to the counter tick |
| `rtl/top_module.v` | `top_module` | Connects divider → counter → digit split → display |
| `sim/tb_top.v` | `tb_top` | Testbench: reset, count up, reverse direction, disable |

Note the file `bcd_to_7segment.v` defines module `bcd_to_7seg`, which is the name
`display_controller` instantiates — the folder is self-contained as-is.

![Common-anode truth table](images/common-anode-truth-table.png)

*Handwritten common-anode segment truth table from the pre-lab (segment on = 0).*

## Results

The report documents each module and the ModelSim simulation waveform of `tb_top`
(clock, reset, enable, up/down, `seg`, `an`):

![Simulation waveform](images/simulation-waveform.jpg)

Honest limits of the archived version: `clock_divider` toggles after only ~50 input
cycles, which is a simulation-friendly value — it must be raised (e.g. to ~25,000,000
for a 1 Hz tick from 50 MHz) before the count is readable on the board. The
testbench window is also short (~1.25 µs), so the display refresh
(`refresh_counter[15]`) does not step through all four digits in the captured
waveform. No UCF constraints file for this lab was in the archive, so Nexys2 pin
assignments (clock, switches/buttons, `seg`, `an`) need to be added in ISE before
programming the board.

## How to run

**ModelSim:** create a project, add everything in `rtl/` and `sim/tb_top.v`, compile,
simulate `tb_top`, and add `clk, reset, enable, up_down, seg, an` (plus
`uut/count` and `uut/slow_clk` for a clearer view) to the wave window. Extend the
testbench delays if you want to watch the digits multiplex.

**ISE (Nexys2 / Spartan-3E):** add `rtl/*.v` with `top_module` as top, raise the
clock-divider terminal count as noted above, add a UCF for the Nexys2 clock,
reset/enable/up-down inputs and the 7-segment `seg`/`an` pins, then synthesise and
program.

Repository check: `rtl/*.v + sim/tb_top.v` compile cleanly together with Icarus
Verilog (`iverilog -Wall`, no warnings).

## Extra — midterm practice

[`extra/midterm-practice/mid-codes.txt`](extra/midterm-practice/mid-codes.txt) is a
related piece of my own code from 8 April 2026 (ISE headers in the file), kept
exactly as saved: a 50 MHz design where a parameterized `CLOCK` divider steps a
single 7-segment digit (1↔2) once a second and toggles an LED on a 2-second clock,
plus the same `bcd_to_7seg` decoder and a PlanAhead UCF snippet. It is a scratch
text file, not a ready project — the `CLOCK` module is pasted twice and the UCF
snippet stops before `seg[0]`, so it will not compile as one file without tidying.
