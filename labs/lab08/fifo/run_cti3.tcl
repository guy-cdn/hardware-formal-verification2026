# a_full is still not inductive with the helpers a_count and a_vld: the
# third counterexample to induction.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo
clock clk
reset rst

# The second CTI had 7 words but no valid entry. Prove a_count and a_vld...
prove -property {*a_count *a_vld}

# ...and look for a CTI again, now assuming both.
prove -property {*a_full} -sst 2 -with_proven
