# Virtual timing reference for this combinational RCA.
# This is used for illustrative I/O timing constraints; the design has no clocked registers.
create_clock -name virtual_clk -period 10

set_input_delay 0.5 -clock virtual_clk [all_inputs]
set_output_delay 0.5 -clock virtual_clk [all_outputs]
