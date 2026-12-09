# Elastic BMC: skip the Trace Attempts that cannot succeed.
# 32 entries; -bbox_a keeps Jasper from black-boxing mem if you try more.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo -parameter DEPTH 32 -bbox_a 100000
reset rst
clock clk

# 32 + 31 pushes are needed, one per cycle, so the length is 64.
# All Trace Attempts, from 1 to 64: about 15 to 30 seconds.
prove -property {*c_wrapped} -engine B -verbosity 11 -orchestration off

# Again, starting directly at Trace Attempt 64: about 1 second.
clear -result
set_engineB_first_trace_attempt 64
prove -property {*c_wrapped} -engine B -verbosity 11 -orchestration off
