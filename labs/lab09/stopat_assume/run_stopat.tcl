# Proving a_done with a stopat, and no assumptions.
analyze -sv09 job.v
# Keep the hash in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

# cycles_needed becomes a free input: any value, in any cycle.
stopat cycles_needed

# A spurious counterexample: cycles_needed is 0 or above 8, which the
# real design never computes.
prove -property job.a_done
