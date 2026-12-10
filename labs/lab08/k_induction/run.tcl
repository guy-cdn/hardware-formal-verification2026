# k-induction: ast is not inductive (k = 1), but it is k-inductive.
analyze -sv09 counter.v
elaborate -top counter
clock clk
reset rst

# A counterexample to induction: a state where ast holds, followed by
# one where it fails (from a state that cannot be reached).
prove -property counter.ast -sst 1

# The k-induction engine proves it. Watch the depth it needs.
clear -result
prove -property counter.ast -engine Hps
