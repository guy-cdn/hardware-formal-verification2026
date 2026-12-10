# ast is k-inductive: the k-induction engine proves it.
analyze -sv09 counter.v
elaborate -top counter
clock clk
reset rst

# Watch the depth it needs.
prove -property counter.ast -engine Hps
