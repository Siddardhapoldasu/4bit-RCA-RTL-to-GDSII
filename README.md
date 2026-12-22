# 4-bit Ripple Carry Adder — RTL-to-GDSII (SKY130HD)

A 4-bit Ripple Carry Adder implemented in Verilog and taken through a physical-design flow to GDSII using the SKY130HD standard-cell platform.

## Project overview

The design contains four cascaded full-adder stages. Each stage adds one bit from operands `A` and `B`, propagates the carry to the next stage, and produces a 4-bit sum and final carry output.

**Top module:** `rca4`

**RTL source:** `4bit_rtl.v`

**Technology platform:** SKY130HD

## Tools used

- **Verilog HDL** — RTL design and testbench
- **Yosys** — RTL synthesis and technology mapping
- **OpenROAD** — floorplanning, pin placement, standard-cell placement, PDN generation and routing
- **SKY130HD PDK** — standard-cell LEF, Liberty and GDS data
- **KLayout** — GDSII stream-out and layout viewing

## RTL-to-GDSII flow completed

1. RTL design and functional testbench
2. Logic synthesis with Yosys
3. Technology mapping to SKY130HD standard cells
4. Floorplan initialization
5. I/O pin placement and standard-cell placement
6. Tap-cell insertion and power-distribution network generation
7. Global routing
8. Detailed routing
9. GDSII stream-out using KLayout

## Implementation summary

- 4-bit combinational ripple-carry adder
- 13 technology-mapped logic-cell instances in the synthesized netlist
- 77 tap cells inserted during the PDN stage
- Standard-cell placement completed with zero placement failures
- Global and detailed routing completed
- GDSII stream-out completed
- Final layout file: `rca4.gds`

## Repository contents

| Path | Description |
|---|---|
| `4bit_rtl.v` | Verilog RTL for the full adder and 4-bit RCA |
| `4bitr_tb.v` | Functional simulation testbench |
| `rca4.blif` | Yosys-generated Boolean netlist |
| `rca4.gds` | GDSII layout artifact already present in this repository |
| `constraints/constraint.sdc` | Virtual-clock I/O timing constraints for the combinational design |
| `scripts/floorplan.tcl` | OpenROAD floorplanning script |
| `scripts/placement.tcl` | I/O pin and standard-cell placement script |
| `scripts/pdn.tcl` | Tap-cell insertion and PDN script |
| `scripts/routing.tcl` | Global and detailed routing script |
| `docs/flow-and-results.md` | Completed flow stages and checkpoint summary |
| `docs/verification-status.md` | DRC/LVS status and outstanding checks |

The root-level `rca4.def` is retained from an earlier flow iteration and is **not** the final SKY130HD routed DEF checkpoint. The final routed DEF from the CHIPCRAFT workspace is named `rca4_routed.def`.

## Verification status

- **Placement:** completed; placement checker reported zero placement failures.
- **Routing:** global and detailed routing completed. The detailed-router DRC report was empty.
- **KLayout stream-out:** completed; the stream-out utility reported that all LEF cells had matching GDS/OAS cells and no orphan cells in the final layout.
- **Foundry-style SKY130 DRC:** run completed and produced 7 markers in the `li.3` (minimum local-interconnect spacing) category. These markers have not been resolved or signed off.
- **LVS:** not run.

The project demonstrates an RTL-to-GDSII implementation flow. It is **not claimed to be DRC-clean, LVS-clean, signoff-complete or fabrication-ready**.

## Functional simulation

The testbench can be simulated with Icarus Verilog:

```bash
iverilog -g2012 -o rca4_sim 4bit_rtl.v 4bitr_tb.v
vvp rca4_sim
```

To view the generated waveform (when enabled), open the VCD file with GTKWave:

```bash
gtkwave rca4.vcd
```

## Reproducibility note

The Tcl scripts use the installed SKY130HD platform path and expect the workspace structure shown in `docs/flow-and-results.md`. Export `PROJECT` and `PLATFORM` before invoking OpenROAD. The scripts are flow-stage examples based on the completed CHIPCRAFT run; they are not a substitute for a full PDK signoff flow.
