# a_full is not inductive: a counterexample to induction.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo
clock clk
reset rst

# A 2-cycle trace: a_full holds in cycle 1 and fails in cycle 2. Cycle 1
# cannot be reached from reset. Jasper finds count == 9 (impossible with 8
# entries) and 6 valid entries; a pop makes count == 8 with only 6 valid.
prove -property {*a_full} -sst 2
