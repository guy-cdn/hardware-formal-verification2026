# Proving ast with initial value abstraction.
analyze -sv09 fifo.v
elaborate -top fifo -disable_auto_bbox
clock clk
reset rst

# Free the initial values of the three registers: the run may start in
# any state of wptr, rptr and count...
abstract -init_value wptr
abstract -init_value rptr
abstract -init_value count
# ...but only in a state where they agree (in the first cycle only:
# -bound 1). The reset state (all 0) is one of these states, so every
# run of the real design is still a run here.
assume -bound 1 {count <= 8'd128 && count[6:0] == wptr - rptr}

# Fast (2 s).
prove -property fifo.ast -engine M -orch off
