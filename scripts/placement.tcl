# Standard-cell and I/O pin placement.
# Requires the floorplan database to exist.
# Run with PROJECT and PLATFORM exported in the environment.

set project $::env(PROJECT)
set platform $::env(PLATFORM)

read_lef "$platform/lef/sky130_fd_sc_hd.tlef"
read_lef "$platform/lef/sky130_fd_sc_hd_merged.lef"
read_liberty "$platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"
read_db "$project/floorplan/rca4_floorplan.odb"

make_tracks
place_pins -hor_layers met3 -ver_layers met2

global_placement -density 0.30
detailed_placement
check_placement -verbose

write_db "$project/placement/rca4_placed.odb"
write_def "$project/placement/rca4_placed.def"
exit
