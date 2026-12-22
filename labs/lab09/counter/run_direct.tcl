# Attempt 1: proving ast on the real design.
analyze -sv09 test.v
elaborate -top test -disable_auto_bbox
clock clk
reset rst

# Hard to converge: done is about 4.3 billion cycles deep.
prove -property test.ast -time_limit 1m
