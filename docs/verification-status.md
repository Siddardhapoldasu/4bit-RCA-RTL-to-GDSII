# Verification status

## KLayout stream-out

- GDSII file generated: `rca4.gds`
- Stream-out utility message: all LEF cells had matching GDS/OAS cells
- Stream-out utility message: no orphan cells in the final layout

## SKY130 DRC

The SKY130 DRC run completed and produced seven markers in category `li.3`.

Rule definition:
```
not_in_cell5_li.space(0.17, euclidian)
li.3 : min. li spacing : 0.17um
```

Reported marker distribution:
- Top-level `rca4`: 3
- `sky130_fd_sc_hd__xor3_1`: 2
- `sky130_fd_sc_hd__a21oi_1`: 1
- `sky130_fd_sc_hd__o21ai_0`: 1

These markers are still under investigation. No DRC-pass claim is made.

## LVS

LVS has not been run. No LVS-pass claim is made.
