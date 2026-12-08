# BMC on a valid assert: there is no CEX to find.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo
reset rst
clock clk

# Watch the structure size and the time of each Trace Attempt. Engine B
# may never finish, hence the time limit.
prove -property {*a_data} -engine B -verbosity 11 -orchestration off -time_limit 3m
