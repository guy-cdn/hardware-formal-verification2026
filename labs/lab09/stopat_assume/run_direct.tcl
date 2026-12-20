# Proving a_done on the full design.
analyze -sv09 job.v
# -bbox_mod keeps Jasper from black-boxing the 64-bit % in job.v.
elaborate -top job -bbox_mod 1000
clock clk
reset rst

# The engine must reason about the whole mixing function: no result.
prove -property job.a_done -time_limit 1m
