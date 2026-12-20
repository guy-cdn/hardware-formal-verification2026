# Proving a_done on the full design.
analyze -sv09 job.v
# Keep the arithmetic in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

# The engine must reason about the multiplier and the remainder: no result.
prove -property job.a_done -time_limit 1m
