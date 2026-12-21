# Proving a_done on the full design.
analyze -sv09 job.v
# Keep the hash in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

# The hash drives left: no result.
prove -property job.a_done -time_limit 1m
