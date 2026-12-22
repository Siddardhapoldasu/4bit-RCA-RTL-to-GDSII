# Run with PROJECT and PLATFORM exported in the environment.
# Example:
# export PROJECT="$HOME/4bit_RCA_OpenROAD"
# export PLATFORM="/apps/vlsi/src/OpenROAD-flow-scripts/flow/platforms/sky130hd"
# /apps/vlsi/bin/openroad -exit scripts/floorplan.tcl

set project $::env(PROJECT)
set platform $::env(PLATFORM)

read_lef "$platform/lef/sky130_fd_sc_hd.tlef"
read_lef "$platform/lef/sky130_fd_sc_hd_merged.lef"
read_liberty "$platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"
read_verilog "$project/synthesis/rca4_sky130.v"
link_design rca4

initialize_floorplan -die_area {0 0 100 100} \
                     -core_area {10 10 90 90} \
                     -site unithd

make_tracks

write_def "$project/floorplan/rca4_floorplan.def"
write_db "$project/floorplan/rca4_floorplan.odb"
exit
