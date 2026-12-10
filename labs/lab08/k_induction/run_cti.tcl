# ast is not inductive: a counterexample to induction.
analyze -sv09 counter.v
elaborate -top counter
clock clk
reset rst

# A state where ast holds, followed by one where it fails. The first state
# cannot be reached from reset.
prove -property counter.ast -sst 1
