# Proving, on the full design, what run_stopat_assume.tcl assumes.
analyze -sv09 job.v
# Keep the hash in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

# No stopat here: cycles_needed is computed by the real hash. Both
# follow from the last step ({1'b0, h[2:0]} + 1), whatever the hash
# computes.
assert -name needed_min {cycles_needed >= 1}
assert -name needed_max {cycles_needed <= 8}
prove -property {needed_min needed_max} -time_limit 1m
