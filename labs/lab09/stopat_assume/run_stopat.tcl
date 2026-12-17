# Removing the mixing function with a stopat.
analyze -sv09 job.v
elaborate -top job
clock clk
reset rst

# cycles_needed becomes a free input: any value, in any cycle.
stopat cycles_needed

# A spurious counterexample: cycles_needed is 0 or above 7, which the
# real function never computes.
prove -property job.a_done
