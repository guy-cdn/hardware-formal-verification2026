# Strengthening: proving a_full with helpers.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo
clock clk
reset rst

# A counterexample to induction for a_full: count == 7 with no valid entry
# (unreachable); one push makes the FIFO full with a single valid entry.
prove -property {*a_full} -sst 1

# Prove the helpers by induction.
clear -result
prove -property {*a_count *a_ptrs *a_vld} -engine Hps -orchestration off

# With the helpers proven, a_full is inductive.
prove -property {*a_full} -with_proven -engine Hps -orchestration off
