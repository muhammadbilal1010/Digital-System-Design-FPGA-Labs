# Lab 10 — Design and Implementation of a Vending Machine on FPGA

**Muhammad Bilal — FA23-BCE-061** · Digital System Design (EEE-344), COMSATS University Islamabad · Digilent Nexys2 (Spartan-3E)

Report date: 19 May 2026 · Full report: [`docs/Lab-10_Report_Muhammad-Bilal_FA23-BCE-061.pdf`](docs/Lab-10_Report_Muhammad-Bilal_FA23-BCE-061.pdf)

> **Source-code status:** the vending-machine Verilog files and UCF were **not in the archive** — only the submitted report was. No code has been rewritten or invented here; the report's code screenshots and simulation waveform are included in [`images/`](images/).
>
> A folder named `lab10_dld` in the source archive turned out to be unrelated material: a 2018 Digital Logic Design sequence-detector project (Mealy/structural `1010`-style detector, instructor-headed files), not this DSD vending machine. It is therefore **not** included in this lab, to avoid presenting someone else's, different-course code as this lab's design.

## Task

Implement a finite-state / case-structure FSM design in Verilog on the FPGA: a vending-machine controller that accepts coin inputs and a product selection through switches/buttons, verifies payment, dispenses the product, returns change, and resets automatically after dispensing.

## Design (as shown in the report)

| Module | Role |
|---|---|
| `Vending_machine` | Top level: `clk`, `coin[3:0]`, `product_sel[3:0]` in; `product[3:0]`, `Anode[3:0]`, `disp7[6:0]` out. Instantiates the coin, selection, dispense and 7-segment display chain |
| `coin_input` | Accumulates `amount[7:0]`: `0001` → +5 (nickel), `0010` → +10 (dime), `0100` → +25 (quarter), `1000` → amount = 0 and `Master_reset` asserted |
| `Product_select` | Prices the four products: 55, 60, 65 and 70 (cleared to 0 on `Master_reset`) |
| `dispense` | If `amount >= product_price`, outputs the one-hot `product` and `change = amount - product_price`; while payment is insufficient the display value is `{product_price, amount}`, so price and amount are shown side by side; cleared on `Master_reset` |
| Display chain (instantiated in the top level; source not shown in the report) | `clk_div`, BCD conversion, `refreshcounter`, `anodecontrol`, `BCDcontrol`, `BCDto7Seg` — multiplexed 4-digit 7-segment display |
| `tb_vendingmachine` | Testbench shown in the report: 10 ns clock, reset coin code, then nickel/nickel/dime/quarter sequences against a selected product |

## Results

Simulation waveform from the report (`product`, `Anode`, `disp7`, `clk`, `coin`, `product_sel`): the anode multiplexing cycles continuously, and `product` asserts (`0001`) once the inserted coins reach the selected product's price, then clears on reset.

![Simulation waveform](images/simulation-waveform.png)

| Top level | Dispense / change logic |
|---|---|
| ![top](images/code-vending-machine-top.png) | ![dispense](images/code-dispense-module.png) |

## Conclusion (from the report)

The FSM/case-structure approach handled coin counting, payment verification, dispensing and correct change, and the automatic reset after dispensing streamlined operation and improved reliability.

A limitation visible in the submitted screenshots, noted for honesty: `coin_input` accumulates `amount` in a combinational `always @(coin)` block rather than a clocked, edge-detected process, so on hardware a held coin switch is not the same as one clean coin event. A clocked version with switch debouncing/edge detection would be the next revision.

## Contents

- `docs/` — submitted report (4 pages)
- `images/` — code screenshots and waveform extracted from the report
