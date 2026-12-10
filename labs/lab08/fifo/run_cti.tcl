# a_full is not inductive: a counterexample to induction.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo
clock clk
reset rst

# count == 7 with no valid entry (unreachable); one push makes the FIFO full
# with a single valid entry.
prove -property {*a_full} -sst 1
