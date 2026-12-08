# BMC finds a cover trace: the FIFO is full, and its oldest word is in
# the last entry.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo
reset rst
clock clk

# Expected: covered, length 16 (15 pushes, one per cycle, and 7 pops
# along the way).
prove -property {*c_wrapped} -engine B -verbosity 11 -orchestration off
