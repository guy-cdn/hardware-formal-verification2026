# Helper assertions.
analyze -sv09 counter.v
elaborate -top counter
clock clk
reset rst

# Directly: does not converge (k-induction would need k = 2^32).
prove -property counter.ast -engine Hps -orchestration off -time_limit 1m

# Define a helper and prove it (it is inductive).
assert -name helper {c1 == c2}
prove -property helper -engine Hps -orchestration off

# Prove ast again, now using the proven helper.
prove -property counter.ast -with_proven -engine Hps -orchestration off
