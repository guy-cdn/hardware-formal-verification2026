# Proving, on the full design, what run_stopat_assume.tcl assumes.
analyze -sv09 job.v
# Keep the arithmetic in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

# No stopat here: cycles_needed is computed by the real function.
assert -name needed_min {cycles_needed >= 1}
assert -name needed_max {cycles_needed <= 5}
prove -property {needed_min needed_max}
