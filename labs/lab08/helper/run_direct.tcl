# Directly: does not converge (k-induction would need k = 2^32).
analyze -sv09 counter.v
elaborate -top counter
clock clk
reset rst

prove -property counter.ast -engine Hps -orchestration off -time_limit 1m
