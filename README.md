# 4-bit Ripple Carry Adder — RTL to GDSII

Complete RTL-to-GDSII flow for a 4-bit Ripple Carry Adder, built with
Yosys (synthesis) and Qflow (placement, routing, STA, DRC, LVS) on the
osu018 standard-cell library.

## Flow
1. RTL design in Verilog (4bit_rtl.v)
2. Functional verification with a self-checking testbench, verified in GTKWave
3. Synthesis with Yosys, mapped to standard cells
4. Placement, routing, static timing analysis, DRC and LVS via Qflow

## Results
- 29 standard cells (AOI21X1, BUFX2, NAND2X1, NAND3X1, NOR3X1, OAI21X1)
- Placed across 6 standard-cell rows
- Die area: ~15 um^2 (4.16 um x 3.6 um)
- DRC and LVS clean
- Final GDSII layout verified in KLayout

## Files
- 4bit_rtl.v: RTL source
- 4bitr_tb.v: testbench
- rca4.blif: synthesized gate-level netlist
- rca4.def: placed-and-routed design
- rca4.gds: final GDSII layout
