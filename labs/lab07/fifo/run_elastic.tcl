# Elastic BMC: skip the Trace Attempts that cannot succeed.
# 128 entries; -bbox_a keeps Jasper from black-boxing the larger mem.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo -parameter DEPTH 128 -bbox_a 100000
reset rst
clock clk

# 128 + 127 pushes are needed, one per cycle, so the length is 256.
prove -property {*c_wrapped} -engine B -verbosity 11 -orchestration off

# Again, starting directly at Trace Attempt 256.
clear -result
set_engineB_first_trace_attempt 256
prove -property {*c_wrapped} -engine B -verbosity 11 -orchestration off
