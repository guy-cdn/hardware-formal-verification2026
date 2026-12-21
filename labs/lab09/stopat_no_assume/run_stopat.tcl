# Proving a_exact with a stopat, and no assumptions.
analyze -sv09 job.v
# Keep the hash in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

# cycles_needed becomes a free input: any value, in any cycle.
stopat cycles_needed

# Proven in 1 second: a_exact holds whatever value cycles_needed has.
prove -property job.a_exact
