# Physical-design flow and results

This note records the completed run in the NIELIT CHIPCRAFT Linux environment.

## Run summary

| Stage | Tool | Result |
|---|---|---|
| RTL synthesis | Yosys | Completed |
| SKY130HD technology mapping | Yosys + SKY130HD Liberty | Completed |
| Floorplan initialization | OpenROAD | Completed |
| I/O pin placement | OpenROAD | Completed |
| Standard-cell placement | OpenROAD | Completed; 13 instances legalized with zero placement failures |
| Tap-cell insertion | OpenROAD | 77 tap cells inserted |
| PDN generation | OpenROAD | Completed |
| Global routing | OpenROAD | Completed |
| Detailed routing | OpenROAD | Completed |
| GDSII stream-out | KLayout | Completed |

## Main project checkpoints

The workspace used for the run was `~/4bit_RCA_OpenROAD`.

- Synthesis: `synthesis/rca4_sky130.v`
- Floorplan: `floorplan/rca4_floorplan.odb` and `floorplan/rca4_floorplan.def`
- Placement: `placement/rca4_placed.odb` and `placement/rca4_placed.def`
- PDN: `pdn/rca4_pdn.odb` and `pdn/rca4_pdn.def`
- Routing: `routing/rca4_routed.odb` and `routing/rca4_routed.def`
- Final stream file: `gds/rca4.gds`

## Verification status

The KLayout stream-out completed. Its helper reported that all LEF cells had matching GDS/OAS cells and that there were no orphan cells.

A SKY130 DRC deck was also run. It reported **7 markers in rule `li.3`**, which checks minimum local-interconnect spacing (0.17 µm). The markers have not been resolved, so the design is **not DRC-clean**. LVS has **not** been run.

The empty detailed-router DRC report only indicates that the detailed router did not report routing violations; it does not replace full foundry-deck DRC.

This project is a learning/portfolio demonstration of the RTL-to-GDSII flow. It is not claimed to be signoff-clean or fabrication-ready.
