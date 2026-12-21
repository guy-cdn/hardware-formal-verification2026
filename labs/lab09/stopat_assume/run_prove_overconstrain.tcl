# Catching the too-tight assumption: prove it on the full design.
analyze -sv09 job.v
# Keep the hash in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

# No stopat: cycles_needed is computed by the real hash.
# A CEX: the hash can give 6, 7 or 8.
assert -name needed_max_5 {cycles_needed <= 5}
prove -property needed_max_5 -time_limit 1m
