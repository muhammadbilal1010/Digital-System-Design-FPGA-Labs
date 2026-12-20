# Lab 06 — PmodCLP Parallel LCD Interfacing with Nexys2

**Digital System Design (CPE 344)** · Muhammad Bilal · FA23-BCE-061 · 12 May 2026
Submitted to Sir Bilal Qasim. Full report: [docs/Lab-06_Report_Muhammad-Bilal_FA23-BCE-061.pdf](docs/Lab-06_Report_Muhammad-Bilal_FA23-BCE-061.pdf)

(The report cover spells the module "PmodCPL"; the Digilent board and the Verilog
module are `PmodCLP`, which is the spelling used here.)

## Objective

Interface a Digilent PmodCLP parallel character LCD with the Nexys2 FPGA board:
initialise the LCD over its parallel bus and write text to it from Verilog.

## Tasks and results

**Task 1 — display your name on the LCD.** The LCD command table in the report
initialises the display (`0x3C` function set, `0x01` clear, `0x02` return home),
writes `B i l a l` as ASCII data (`0x42 0x69 0x6C 0x61 0x6C`, RS = 1), and ends with
`0x18` (display shift). Board photo from the report:

![Task 1: Bilal on the LCD](images/task1-lcd-bilal.png)

**Task 2 — name and registration number on two lines.** The command table shown in
the report adds `0x0C` (display on) to the initialisation, writes `Bilal`, sends
`0xC0` to set the DDRAM address for line 2, then writes `061`
(`0x30 0x36 0x31`):

![Task 2 command table](images/task2-lcd-commands.png)

![Task 2: Bilal / 061 on the LCD](images/task2-lcd-bilal-061.png)

Critical analysis from the report, in short: the PmodCLP was interfaced with the
Nexys2 using correct pin assignments, the Verilog initialised the LCD commands and
displayed text across two lines, confirming control of the LCD data and instruction
registers; minor adjustments in command order and timing could further improve
display stability and shifting behaviour.

## What is in this folder — and what is missing

| File | What it is |
|---|---|
| `rtl/main_data.v` | Top-level wrapper from the lab material: switch `sw0` selects a data byte (`0x4F` / `0xF4`), `btnr` is reset, `JA[7:0]` is the LCD data bus, `JB[4]` = RS, `JB[5]` = RW, `JB[6]` = E. It instantiates the LCD controller `PmodCLP m1(data, btnr, CLK, JA, JB)` |
| `constraints/Nexys2_500General.ucf` | General Nexys2 UCF trimmed to the clock, button, switch and JA/JB connector pins used here |

**Provenance, honestly:** `main_data.v` carries a 2016 ISE create-date header and
came with the provided lab data — it is reference/lab material, not code I wrote
from scratch, and it has no Digilent copyright header to preserve. The part I
worked on for the tasks was the LCD command table (`LCD_CMDS`, shown in the report
screenshots above), which lives inside the controller module.

**`PmodCLP.v` itself is not in my archive.** The ISE project file lists it
(`verilog work "PmodCLP.v"`) and the synthesis report shows it compiled, but the
source file was not saved in any copy of the lab data, so this folder does **not**
compile on its own (`iverilog`: *Unknown module type: PmodCLP*). I have not
reconstructed it here and passed it off as the original; the exact command tables I
used are documented above and in the report. Digilent's PmodCLP reference design
provides a controller with this interface if you want to rebuild the project.

Smaller mismatches to fix when rebuilding: the UCF constrains net `"clk"` while the
top-level port is `CLK` (case-sensitive), and `main_data` assigns 16-bit literals
(`16'h4F`) to the 8-bit `data` register, which tools truncate to `0x4F`/`0xF4`.

## How to run (once a `PmodCLP` controller is supplied)

**ISE (Nexys2 / Spartan-3E):** add `rtl/main_data.v`, the `PmodCLP` controller with
the `LCD_CMDS` table above, and `constraints/Nexys2_500General.ucf` (fixing the
`clk`/`CLK` name); set `main_data` as top, connect the PmodCLP to JA (data) and JB
(RS/RW/E), synthesise and program. `btnr` resets/restarts the LCD sequence. There
was no testbench for this lab — verification was on the board, as the photos show.
