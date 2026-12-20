# Lab 07 — Block ROM and Block RAM on FPGA (ROM-Fed ALU)

**Digital System Design (EEE-344)** · Muhammad Bilal · FA23-BCE-061 · 12 May 2026
Submitted to Sir Bilal Qassim. Full report: [docs/Lab-07_Report_Muhammad-Bilal_FA23-BCE-061.pdf](docs/Lab-07_Report_Muhammad-Bilal_FA23-BCE-061.pdf)

## Objective

Use Xilinx CORE Generator block memory on the FPGA: store operands in a Block ROM
initialised from a `.coe` file, feed them to an ALU, and select the operation with
the board switches.

**In-lab Task 01 (from the report):** "Design and implement an ALU on FPGA. The
inputs of the ALU will come from ROM. The opcode of the ALU is given by the
switches."

![Block diagram](images/block-diagram.png)

## Design

| File | What it is |
|---|---|
| `rtl/top.v` | `Top_module`: two instances of the ROM core (`b1` at address 3, `b2` at address 2) feeding `A` and `B` into the ALU; `opcode[1:0]` from switches, `sum[4:0]` to LEDs |
| `rtl/aluu.v` | Combinational ALU: `00` add, `01` subtract, `10` AND, `11` OR, 5-bit result |
| `data/test.coe` | ROM initialisation, radix 2: `001, 111, 101, 100, 110, 010, 011, 011` |
| `ip_cores/pre_lab.xco` | CORE Generator settings: Block Memory Generator 7.3, single-port ROM, 3-bit read width, Spartan-3E `xc3s500e-fg320-4`, initialised from `test.coe` |
| `ip_cores/pre_lab.v` | Xilinx-generated simulation wrapper for the core (Xilinx header kept intact) |
| `ip_cores/pre_lab.mif` | Memory image CORE Generator derived from the `.coe` |
| `constraints/Top_module.ucf` | PlanAhead pins: `clk` B8, `opcode` G18/H18 (SW0/SW1), `sum[4:0]` on LEDs E17, K14, K15, J15, J14 |

![ISE hierarchy](images/ise-hierarchy.png)

The only edit made for this repository is in `pre_lab.xco`: the `.coe` path was an
absolute path on the lab PC and is now the relative `../data/test.coe` (the `.xco`
CRC line therefore no longer matches; CORE Generator may warn and regenerate it).
The generated core documentation, example design and ISE build outputs are not
included.

## Results

Board photo from the report — LD3 and LD0 lit:

![FPGA LED output](images/fpga-led-output.png)

That matches the design exactly. From `test.coe`, address 3 holds `100` (A = 4) and
address 2 holds `101` (B = 5), so the four switch settings should give:

| `opcode` | Operation | Result (5-bit) | LEDs |
|---|---|---|---|
| `00` | 4 + 5 | 9 = `01001` | LD3, LD0 ← the report photo |
| `01` | 4 − 5 | `11111` (−1) | all five |
| `10` | 4 AND 5 | 4 = `00100` | LD2 |
| `11` | 4 OR 5 | 5 = `00101` | LD2, LD0 |

(The table is derived from the `.coe` contents and the ALU code; only the addition
case is photographed in the report.)

Critical analysis from the report, in short: the lab built understanding of how
Block ROM/RAM are implemented on FPGA and connected to an ALU, memory
initialisation, data transfer between modules, and hardware verification.

**Honest scope note:** although the lab title and analysis mention Block RAM
(saving output data), the archived, implemented hierarchy is ROM + ALU only — there
is no RAM core or write-back path in the project, and none has been invented here.
There are also width mismatches ISE tolerated: the ROM core is 3-bit data /
16-bit address (depth 50176, far larger than the 8 initialised words), while
`top.v` wires it to 4-bit `A`/`B` and 12-bit address literals, so tools pad the
addresses and zero-extend the data. It works, but a cleaner core would be 4-bit × 8.

## How to run

**ISE (Nexys2 / Spartan-3E xc3s500e-fg320-4):** add `rtl/top.v`, `rtl/aluu.v` and
`constraints/Top_module.ucf`; regenerate the ROM from `ip_cores/pre_lab.xco` with
CORE Generator (or create a single-port Block ROM named `pre_lab` and load
`data/test.coe`); set `Top_module` as top, synthesise, program, and flip SW0/SW1 to
change the operation on the LEDs.

**Simulation:** there was no testbench in the archive. `rtl/aluu.v` compiles alone
with Icarus Verilog; the full top needs the Xilinx `BLK_MEM_GEN_V7_3` simulation
library (XilinxCoreLib) behind `ip_cores/pre_lab.v`, so simulate it in ISim/ModelSim
with the Xilinx libraries, not plain `iverilog`.
