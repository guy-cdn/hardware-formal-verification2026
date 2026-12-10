# Induction by the tool: engine Hps.
analyze -sv09 counter.v
elaborate -top counter
clock clk
reset rst

prove -property counter.ast -engine Hps
