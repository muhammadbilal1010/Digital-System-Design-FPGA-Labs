# Lab 11 — Interfacing of VGA with Nexys2 FPGA Board

**Muhammad Bilal — FA23-BCE-061** · Digital System Design (EEE-344), COMSATS University Islamabad · Digilent Nexys2 (Spartan-3E)

Report date: 19 May 2026 · Full report: [`docs/Lab-11_Report_Muhammad-Bilal_FA23-BCE-061.pdf`](docs/Lab-11_Report_Muhammad-Bilal_FA23-BCE-061.pdf)

> **Provenance — please read:** two related but different artefacts survive for this lab, and they are kept separate here rather than merged into one story.
>
> 1. **The submitted report** describes displaying a stored image: a picture converted to a COE file, loaded into a block ROM, with a controller module (`vga_main`) generating the ROM address from the pixel row/column and passing pixel data to the VGA sync module. Its code screenshots are in [`images/`](images/).
> 2. **The ISE project in the archive** (`src/`, `constraints/`, `ipcore_dir/`) is a 2021-dated Nexys2 project — apparently the provided/starting project for the lab — whose top level displays a moving square (`ball`), not the ROM image. The image ROM core (`rommm`, 50,176 × 3-bit) exists in that project but is **not instantiated** in `vga_top`. The project is included as found, with generated build output removed and an absolute Windows path in the `.xco` sanitised; it is not claimed as original code written for this report.

## VGA timing (common to both)

640×480 timing from a 25 MHz pixel clock (50 MHz board clock ÷ 2):

- Horizontal: 800 pixels/line (640 active + 16 front porch + 96 sync + 48 back porch); `hsync` low for counts 659–755 in this implementation
- Vertical: 525 lines/frame (480 active + blanking); `vsync` low for lines 493–494
- `video_on` only inside 640×480; RGB registered and suppressed during blanking/sync

## Report design (screenshots)

| Module | Role |
|---|---|
| `vga_sync` | Horizontal/vertical counters, sync pulses, `pixel_row`/`pixel_col`, blanking |
| `clk` | Toggles on the board clock to make the pixel clock |
| `vga_main` | Image controller: while `pixel_row <= 223` and `pixel_col <= 223` (a 224×224 = 50,176-pixel image, matching the ROM depth) it increments the 16-bit ROM address and outputs `r/g/b` from the 3-bit ROM data; outside the image it outputs black and wraps the address. Instantiates the ROM as `romvg` |

No top-level screenshot, COE file, waveform or monitor photo is in the report, so the displayed image itself cannot be shown here.

![vga_main ROM controller](images/code-vga-main-rom-controller.png)

## Archive ISE project (as found)

| File | What it is |
|---|---|
| `src/vga_top.v` | 50 MHz → 25 MHz divider, drives the MSB of Nexys2 RGB (3-3-2), instantiates `ball` + `vga_sync` |
| `src/vga_sync.v` | 640×480 sync generator described above |
| `src/ball.v` | A square (half-size 40 px, centred at x=320) that moves vertically once per frame on `vsync` and reverses at the top/bottom; green square on white as wired. Motion constants are as found and were not "fixed" |
| `constraints/vga_top.ucf` | Nexys2 pins: `clk_50MHz` B8, VGA RGB/hsync/vsync |
| `ipcore_dir/rommm.xco` | Block Memory Generator 7.3 settings: single-port ROM, 50,176 × 3-bit, Spartan-3E `xc3s500e-fg320-4`. Original absolute COE path removed; the COE file was not in the archive |
| `ipcore_dir/rommm.mif` | Generated ROM initialisation data (50,176 3-bit words) — the only image data in the archive |

Excluded: Xilinx-generated wrapper/simulation/example files, the `pg058` IP datasheet, bitstream and all ISE build output. `lab11.zip` in the archive was the same project (135 of 141 files byte-identical to the extracted copy; the 6 differences are ISE project/report metadata).

### Verification

- `iverilog vga_top.v vga_sync.v ball.v` compiles cleanly (checked when this folder was assembled; no testbench was in the archive).
- The archive's own map report for `xc3s500e-fg320-4` recorded **66 occupied slices of 4,656 (1%)**, 96 4-input LUTs — for the moving-square top level, not the ROM-image design.

### Rebuilding in ISE

Create an ISE 14.7 project for Spartan-3E `xc3s500e-fg320-4`, add `src/*.v` and `constraints/vga_top.ucf`, set `vga_top` as top, then synthesise/implement/generate the bitstream for the Nexys2. To display the ROM image instead, regenerate `rommm` from the `.xco` (supplying your own COE) and connect a controller such as the report's `vga_main` in place of `ball` — that integration is not present in the archived project.

## Conclusion (from the report)

The lab covered using the FPGA board's VGA port to display a stored image on a monitor: picture → COE file → ROM, with the controller module deciding when and how pixels are displayed and the VGA sync module returning the pixel timing.
