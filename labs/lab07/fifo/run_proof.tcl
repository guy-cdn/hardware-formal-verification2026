# BMC can also prove: the min length and max length bounds meet.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo
reset rst
clock clk

# Look for a "max_length bound" message before the Trace Attempts.
prove -property {*a_count} -engine B -verbosity 11 -orchestration off -time_limit 3m
