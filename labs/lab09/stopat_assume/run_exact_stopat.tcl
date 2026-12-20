# Proving a_exact with a stopat, and no assumptions.
analyze -sv09 job.v
# Keep the arithmetic in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

# cycles_needed becomes a free input: any value, in any cycle.
stopat cycles_needed

# Proven, quickly: a_exact holds whatever the function computes.
prove -property job.a_exact
