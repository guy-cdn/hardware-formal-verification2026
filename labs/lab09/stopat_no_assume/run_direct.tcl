# Proving a_exact on the full design.
analyze -sv09 job.v
# Keep the hash in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

# The engines must carry the hash in every step: no result.
prove -property job.a_exact -time_limit 1m
