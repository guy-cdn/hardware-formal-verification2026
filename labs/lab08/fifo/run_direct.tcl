# Proving a_full directly, by induction, without helpers.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo
clock clk
reset rst

# Induction alone: no result (a_full is not k-inductive for any k).
prove -property {*a_full} -engine Hps -orchestration off -time_limit 1m
