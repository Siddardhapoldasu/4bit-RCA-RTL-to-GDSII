# Global and detailed routing.
# Requires the PDN database to exist.
# Run with PROJECT and PLATFORM exported in the environment.

set project $::env(PROJECT)
set platform $::env(PLATFORM)

read_lef "$platform/lef/sky130_fd_sc_hd.tlef"
read_lef "$platform/lef/sky130_fd_sc_hd_merged.lef"
read_liberty "$platform/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"
read_db "$project/pdn/rca4_pdn.odb"

set_routing_layers -signal met1-met5 -clock met3-met5
set_wire_rc -signal -layer met2
set_wire_rc -clock -layer met4

global_route -congestion_iterations 30 \
    -guide_file "$project/routing/rca4_route.guide"

detailed_route -output_drc "$project/routing/rca4_route_drc.rpt"

write_db "$project/routing/rca4_routed.odb"
write_def "$project/routing/rca4_routed.def"
exit
