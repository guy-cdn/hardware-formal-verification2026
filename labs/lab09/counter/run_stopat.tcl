# Attempt 2: abstraction with a stopat.
analyze -sv09 test.v
elaborate -top test -disable_auto_bbox
clock clk
reset rst

# counter becomes a free input: any value, in any cycle.
stopat counter

# A spurious counterexample: counter jumps to FFFFFFFF without passing
# FFFF, so ok is still 0.
prove -property test.ast
