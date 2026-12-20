# Lab 08 — Switch Debouncer using FSM

**Digital System Design (EEE-344)** · Muhammad Bilal · FA23-BCE-061 · 6 May 2026
Submitted to Sir Bilal Qassim. Full report: [docs/Lab-08_Report_Muhammad-Bilal_FA23-BCE-061.pdf](docs/Lab-08_Report_Muhammad-Bilal_FA23-BCE-061.pdf)

## Objective

Design and implement a switch debouncer in Verilog so that mechanical button bounce
cannot cause multiple unwanted counts: an input is only accepted once it has stayed
stable for a fixed number of clock cycles, and each clean press increments a counter
shown on a 7-segment display.

## Design

| File | Module | Role |
|---|---|---|
| `rtl/debouncer.v` | `debouncer` | Stability-counter debouncer: remembers the last `sample` of `noisy_btn`; any change restarts the count, and `clean_btn` only follows the input after `STABLE_LIMIT = 20` unchanged cycles |
| `rtl/counter_module.v` | `counter_module` | Instantiates the debouncer, detects the rising edge of `clean_btn` (`clean_btn && !btn_d`) and increments a 4-bit counter once per press |
| `rtl/bcd_to_7seg.v` | `bcd_to_7seg` | Common-anode BCD to 7-segment decoder (blank above 9) |
| `rtl/top_module.v` | `top_module` | `clk, rst, btn` in, `seg[6:0]` out |
| `sim/tb_top.v` | `tb_top` | 10 ns clock; a burst of 10 ns bounces that settles high, then two further clean presses, 500 ns apart |

![ISE hierarchy](images/ise-hierarchy.png)

A note on the title: the lab is called "Switch Debouncer using FSM", but the
implemented debouncer is a stability counter rather than an explicit named-state
FSM — the state is held implicitly in `sample`, `cnt` and `clean_btn`. The code here
is the final 6 May 2026 ISE version from the report; the ModelSim copy in my archive
is functionally identical (only headers/comments differ), and an earlier 22 April
draft with a slightly different debouncer formulation is not duplicated here.

## Results

Simulation waveform from the report:

![Simulation waveform](images/simulation-waveform.png)

Critical analysis from the report, in short: the debouncing circuit was implemented
and simulated in Xilinx and verified through a testbench; mechanical bounce can
cause multiple unwanted increments, and the counter-based debouncer ensures signal
stability before accepting an input as valid — the waveform confirms the counter
delays the signal for a fixed number of clock cycles, preventing false triggering.

Repository check (Icarus Verilog, same stimulus as `tb_top`): the design compiles
clean and finishes with `counter = 3`, `seg = 0000110` — exactly one count for the
bouncing press plus one for each clean press, with no extra counts from the bounce.

Honest limits: `STABLE_LIMIT = 20` is, as the code comment says, a
simulation-friendly delay (200 ns at the testbench's 10 ns clock). On the Nexys2 a
real button needs roughly 10–20 ms of stability, i.e. a limit in the hundreds of
thousands at 50 MHz (the 16-bit `cnt` would also need widening). The counter is
4-bit and wraps past 15 while the decoder blanks 10–15, and no UCF or anode control
was in the archive — this lab was verified in simulation.

## How to run

**ModelSim / ISim:** add `rtl/*.v` and `sim/tb_top.v`, simulate `tb_top`, and watch
`btn`, `DUT/CM/DB/clean_btn`, `DUT/counter_out` and `seg` — the bounce burst should
produce a single clean rising edge.

**ISE (Nexys2 / Spartan-3E):** add `rtl/*.v` with `top_module` as top, raise
`STABLE_LIMIT` (and widen `cnt`) as noted above, add a UCF for the clock, reset,
button, `seg` pins and one digit anode, then synthesise and program.
