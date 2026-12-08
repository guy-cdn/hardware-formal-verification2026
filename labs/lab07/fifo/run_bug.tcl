# BMC finds a bug: a_vld on the BUGGY fifo of lab 6, example 1.
analyze -sv09 fifo_bug.v fifo_bug_prop.v
elaborate -top fifo
reset rst
clock clk

# Engine B is a single-property BMC engine.
# -verbosity 11 prints the Trace Attempts; -orchestration off makes sure
# that only engine B runs.
# Expected: CEX, length 10 (Trace Attempts 1-9 have no solution).
prove -property {*a_vld} -engine B -verbosity 11 -orchestration off
