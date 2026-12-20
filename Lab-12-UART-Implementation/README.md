# Lab 12 — Implementation of UART using Nexys2 FPGA Board

**Muhammad Bilal — FA23-BCE-061** · Digital System Design (EEE-344), COMSATS University Islamabad · Digilent Nexys2 (Spartan-3E)

Report date: 12 May 2026 · Full report: [`docs/Lab-12_Report_Muhammad-Bilal_FA23-BCE-061.pdf`](docs/Lab-12_Report_Muhammad-Bilal_FA23-BCE-061.pdf)

> **Source-code status:** no Verilog files, testbenches or UCF for this lab were in the archive — only the submitted report was. The report does print four modules in its text layer (`uart_tx`, `uart_rx`, `uart`, `uart_test`), but the system is **incomplete as printed**: `fifo`, `mod_m_counter` (baud generator), `debounce` and `led8_sseg` are instantiated and never defined, and there are no constraints or testbenches. Those modules were also, per the task statement in the report, **provided** lab files ("You are provided the UART Receiver Verilog file and its testbench…"), not code written from scratch for this lab. They are therefore not extracted here as a buildable, original source tree; read them in the report PDF, and see the accurate summary below. No code has been invented to fill the gaps.

## Tasks (from the report)

1. UART receiver — provided Verilog file and testbench
2. UART transmitter — provided Verilog file and testbench
3. Fully functional UART with interfacing for switches, buttons and the 7-segment display
4. Implement and test the UART on the FPGA for different baud rates

(In the report body the first two code listings appear in the opposite order: "Task 1" prints `uart_tx` and "Task 2" prints `uart_rx`.)

## Design (as printed in the report)

| Module | Role |
|---|---|
| `uart_tx` | FSMD transmitter — `idle → start → data → stop`, 16× oversampling ticks (`s_tick`), `DBIT = 8`, `SB_TICK = 16` (1 stop bit), shifts `din` out LSB-first, `tx_done_tick` on completion |
| `uart_rx` | FSMD receiver — detects the start bit, waits 8 ticks to sample mid-bit, then samples every 16 ticks, shifts into `{rx, b_reg[7:1]}`, `rx_done_tick` after the stop bit |
| `uart` | Full UART: baud-rate generator (`mod_m_counter`, `DVSR = 163` for 19,200 baud from 50 MHz at 16× oversampling, `DVSR_BIT = 8`), receiver, transmitter, and 2²-word RX/TX FIFOs (`FIFO_W = 2`); TX starts whenever its FIFO is non-empty |
| `uart_test` | Board test circuit: received byte shown on the 7-segment display via `led8_sseg`, LEDs show `tx_full` / `rx_empty`, a debounced button reads the RX FIFO and writes back `rec_data + 1` — an increment-and-echo loopback test. `reset` is tied to `1'b0` as printed |
| *Missing from the report/archive* | `fifo`, `mod_m_counter`, `debounce`, `led8_sseg`, all testbenches, and the Nexys2 UCF |

Default configuration as printed: **19,200 baud, 8 data bits, 1 stop bit, no parity**, 4-word FIFOs. Other baud rates (Task 4) are obtained by changing `DVSR = 50 MHz / (16 × baud)`.

## Results

The report contains no simulation waveforms, terminal screenshots or hardware photos, and gives no measured baud-rate table, so no results figures are shown here rather than inventing them.

## Critical analysis / conclusion (from the report)

UART transmits data serially with serial-to-parallel conversion at the receiver and no shared clock; start and stop bits tell the receiver when data is about to flow and when it stops. In the post-lab the UART was implemented on the FPGA for different baud rates.

## Contents

- `docs/` — submitted report (5 pages, including the four printed module listings)

Another student's Lab 12 PDF that was present in the source archive was excluded and is not in this repository.
