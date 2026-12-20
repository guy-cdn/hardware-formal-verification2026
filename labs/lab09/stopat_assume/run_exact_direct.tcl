# Proving a_exact on the full design.
analyze -sv09 job.v
# Keep the arithmetic in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

# The function is part of the model: no result.
prove -property job.a_exact -time_limit 1m
