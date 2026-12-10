# prove -from: reach a deep cover in two steps.
# The cover c_wrapped of run_elastic.tcl, now with 128 entries. From reset,
# a shortest cover trace has length 256 (255 pushes), too deep for engine B.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo -parameter DEPTH 128 -bbox_a 100000
reset rst
clock clk

# Directly from reset: engine B does not finish within the time limit.
prove -property {*c_wrapped} -engine B -verbosity 11 -orchestration off -time_limit 30s

# Step 1: a waypoint -- the FIFO holds 127 words (127 pushes, length 128).
cover -name c_almost {count == 127}
prove -property c_almost -engine B -verbosity 11 -orchestration off

# Step 2: BMC again, but starting from the last state of c_almost's cover
# trace instead of from reset (128 more pushes, 127 of them with a pop).
prove -property {*c_wrapped} -from c_almost -engine B -verbosity 11 -orchestration off
