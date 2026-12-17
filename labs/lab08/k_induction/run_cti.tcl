# ast is not inductive: a counterexample to induction.
analyze -sv09 counter.v
elaborate -top counter
clock clk
reset rst

# A 2-cycle trace: ast holds in cycle 1 and fails in cycle 2. Cycle 1
# cannot be reached from reset. (-sst gives the trace length in cycles:
# -sst 1 would give a single state where ast fails.)
prove -property counter.ast -sst 2
