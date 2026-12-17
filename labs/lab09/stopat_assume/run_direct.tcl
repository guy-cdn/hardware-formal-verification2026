# Proving a_done on the full design.
analyze -sv09 job.v
elaborate -top job
clock clk
reset rst

# The engine must reason about the whole mixing function: no result.
prove -property job.a_done -time_limit 1m
