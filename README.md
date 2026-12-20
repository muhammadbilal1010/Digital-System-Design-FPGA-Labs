# Digital System Design — FPGA Labs in Verilog

Twelve Digital System Design labs by **Muhammad Bilal** (FA23-BCE-061), Computer Engineering, COMSATS University Islamabad — Verilog RTL simulated in **ModelSim** and implemented with **Xilinx ISE** on the **Nexys2 (Spartan-3E)** FPGA board, February–May 2026.

The course runs from a gate-level full adder to complete board peripherals: arithmetic units first (adders, multipliers), then counters and displays, then memory, FSMs and interfaces — LCD, PS/2 keyboard, VGA and UART. It ends in a separate final project: [FPGA Pipelined Image Processing](https://github.com/muhammadbilal1010/FPGA-Pipelined-Image-Processing), a 128×128 3×3 convolution engine with BRAM streaming and VGA output.

Each lab folder is self-contained: a README explaining the objective, tasks, modules and results, the source and testbenches where they survive, constraints, screenshots from the submitted report, and the full report PDF in `docs/`.

## The labs

| # | Lab | What was built | Tools | In this folder |
| --- | --- | --- | --- | --- |
| 01 | [Introduction to Verilog, ModelSim and FPGA](Lab-01-Introduction-to-Verilog-ModelSim-and-FPGA/) | Boolean function in gate, dataflow and behavioural modelling; half/full adder; BCD double-dabble converter; full adder on the board | ModelSim, ISE, Nexys2 | RTL, 5 testbenches, UCF, report, waveforms, board photo |
| 02 | [Ripple Carry Adder and 4-Bit Multiplier](Lab-02-Ripple-Carry-Adder-and-4-Bit-Multiplier/) | 4-bit add/subtract with overflow, gate-level 4-bit multiplier, BCD converter | ModelSim | RTL, testbenches, report, task sheet, waveforms |
| 03 | [Carry Lookahead Adder](Lab-03-Carry-Lookahead-Adder/) | 4-bit expanded CLA and a 16-bit carry-lookahead adder | ModelSim, ISE | RTL, testbenches, report, waveforms |
| 04 | [Booth Multiplier](Lab-04-Booth-Multiplier/) | 4-bit Booth (signed, ModelSim and FPGA versions), 8-bit Booth vs 8-bit binary multiplier | ModelSim, ISE | RTL, testbenches, report, waveform |
| 05 | [Four-Digit Decimal Counter](Lab-05-Four-Digit-Decimal-Counter/) | Up/down counter 0–9999, clock divider, binary-to-digits, multiplexed 7-segment display | ModelSim, Nexys2 | 6 RTL modules, testbench, report, waveform |
| 06 | [PmodCLP Parallel LCD](Lab-06-PmodCLP-Parallel-LCD/) | HD44780-style LCD command sequences — name, then name + registration on two lines, display shift | ISE, Nexys2, PmodCLP | Provided top + constraints, report, board photos (controller source not archived) |
| 07 | [Block ROM/RAM on FPGA](Lab-07-Block-ROM-RAM-FPGA/) | Two COE-initialised block ROMs feeding a custom ALU, result on LEDs | ISE, CORE Generator, Nexys2 | RTL, IP core, COE, UCF, report, photos |
| 08 | [Switch Debouncer](Lab-08-Switch-Debouncer-FSM/) | Stability-counter debouncer, press counter, 7-segment display | ModelSim, ISE | RTL, testbench, report, waveform |
| 09 | [PS/2 Keyboard Interfacing](Lab-09-PS2-Keyboard-Interfacing/) | 11-bit PS/2 frame capture, Set-2 scancode decode for digits, LEDs + 7-segment | ISE, Nexys2 | Report + screenshots (source not archived) |
| 10 | [Vending Machine FSM](Lab-10-Vending-Machine-FSM/) | Coin accumulation (+5/+10/+25), four products, dispense, change and display | ModelSim/ISE | Report + waveform (source not archived) |
| 11 | [VGA Interfacing](Lab-11-VGA-Interfacing/) | Report: 224×224 ROM image over VGA. Archived ISE project: VGA sync with a moving square and the image ROM core | ISE, Nexys2 | Archived ISE project, UCF, IP core, report |
| 12 | [UART Implementation](Lab-12-UART-Implementation/) | 19,200 baud 8N1 transmitter/receiver with FIFOs and a +1 echo loopback test, from provided files | ISE, Nexys2 | Report (source not archived) |

## How to use this repository

**Simulation (ModelSim):** each lab README lists its exact files. In general:

```tcl
vlib work
vlog rtl/*.v sim/<testbench>.v
vsim <testbench_module>
add wave -r /*
run -all
```

**Hardware (Xilinx ISE):** create a project for Spartan-3E `xc3s500e`, package `fg320`, speed grade `-4` (Nexys2), add the lab's `rtl/` and `constraints/`, regenerate any IP cores from the included `.xco` files, then synthesise, implement and program over JTAG.

Generated tool output — bitstreams, netlists, ModelSim `work/` libraries, caches and logs — is intentionally not committed; see [`.gitignore`](.gitignore).

## An honest note on completeness

This is the course record as archived, not a cleaned-up rewrite. Code is the original submitted code, including known limitations, which each lab README documents rather than hides — for example a shared carry net in the Lab 02 multiplier, a 16-bit CLA that is a recurrence rather than expanded lookahead, and a Lab 07 design that is ROM-only despite its title. Labs 09, 10 and 12 survive as reports and screenshots only, Lab 06's LCD controller source was never saved, and Lab 11's archived project is the provided starting project rather than the ROM-image top described in the report. Provided or reference code is labelled as such wherever it appears; nothing here is claimed as original that was not.

Results quoted are from the submitted reports or from re-running the committed code, and are labelled which. No utilisation, timing or performance number is invented.

## Author

**Muhammad Bilal** — FA23-BCE-061, Computer Engineering, COMSATS University Islamabad. Digital System Design (EEE-344 / CPE 344), February–May 2026.

Final project from this course: **[FPGA-Pipelined-Image-Processing](https://github.com/muhammadbilal1010/FPGA-Pipelined-Image-Processing)**
