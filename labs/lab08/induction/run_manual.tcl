# Induction by hand, with BMC (engine B).
analyze -sv09 counter.v
elaborate -top counter
clock clk
reset rst

# Base case: no CEX of length 1, from reset.
prove -property counter.ast -engine B -max_trace_length 1

# Induction step: from ANY state (no reset) where ast holds, ast holds in
# the next cycle -- no CEX of length 2 for c1 == c2 |=> c1 == c2.
reset -none
assert -name induction_step {c1 == c2 |=> c1 == c2}
prove -property induction_step -engine B -max_trace_length 2
