# Lab 09 — Interfacing of PS/2 Keyboard with Nexys2 FPGA Board

**Muhammad Bilal — FA23-BCE-061** · Digital System Design (EEE-344), COMSATS University Islamabad · Digilent Nexys2 (Spartan-3E)

Report date: 19 May 2026 · Full report: [`docs/Lab-09_Report_Muhammad-Bilal_FA23-BCE-061.pdf`](docs/Lab-09_Report_Muhammad-Bilal_FA23-BCE-061.pdf)

> **Source-code status:** the Verilog source files and UCF for this lab were **not in the archive** — only the submitted report was. No code has been rewritten or invented here. The report's own code screenshots are included in [`images/`](images/) and summarised below, so the design can be read exactly as submitted.

## Task

Create a circuit that accepts scan codes from a keyboard attached to the PS/2 interface of the Nexys-2 board. The binary pattern of the scan code is displayed on the LEDs, and if a scan code for one of the `0`–`9` keys arrives, the numeral is displayed on one of the board's 7-segment digits.

## Design (as shown in the report)

| Module | Role |
|---|---|
| `main` | Captures the 11-bit PS/2 frame on the falling edge of the keyboard clock into `kb_data[10:0]`, extracts the 8 data bits as `nb_data = kb_data[8:1]` (start bit discarded; parity/stop are the top bits), drives the LEDs with the scan code, fixes `muxControl = 4'b1011` to enable one 7-segment digit, and instantiates the decoder |
| `scancode` | Combinational decoder from the 8-bit scan code to a 7-segment pattern (`segreg[6:0]`) for the ten digit keys — Set-2 codes `0x45, 0x16, 0x1E, 0x26, 0x25, 0x2E, 0x36, 0x3D, 0x3E, 0x46` for `0`–`9` — with all segments off (`7'b1111111`) for any other key |

## Results

Implemented on the Nexys2 board — the report's hardware photo shows the board running with LEDs lit and a digit on the 7-segment display:

![Nexys2 FPGA implementation](images/fpga-implementation-nexys2.png)

| Main module | Scan-code decoder |
|---|---|
| ![main](images/code-main-module.png) | ![scancode](images/code-scancode-decoder.png) |

## Critical analysis (from the report)

The report itself identifies the main weakness of the screenshot design: the data-capture logic is clocked directly by the external, asynchronous keyboard clock (`KB_clk`), which violates synchronous design principles and creates a clock-domain-crossing (CDC) / metastability risk. The correction described in the report is to clock all logic from the system clock (`sys_clk`), synchronise the keyboard clock, and use a synchronised `edge_found` pulse to shift `kb_data` into a 10-bit register — after 11 cycles the lower 8 bits hold the scan code, the upper 2 bits the stop and parity bits, and the start bit is shifted out and discarded. That corrected version is described in the report text; it is not among the screenshots, and no source file for either version was in the archive.

## Contents

- `docs/` — submitted report (3 pages, cover carries name and registration number)
- `images/` — code screenshots and hardware photo extracted from the report
