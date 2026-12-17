# a_full is still not inductive with the helper a_count: the next
# counterexample to induction.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo
clock clk
reset rst

# The first CTI had count == 9. Prove a_count (count <= DEPTH)...
prove -property {*a_count}

# ...and look for a CTI again, now assuming the proven a_count.
prove -property {*a_full} -sst 2 -with_proven
