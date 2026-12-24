# Proving ast on the FIFO, from reset.
analyze -sv09 fifo.v
elaborate -top fifo -disable_auto_bbox
clock clk
reset rst

# The engine has to find out, on its own, how wptr, rptr and count are
# related, and a full FIFO is 128 writes away from reset. Slow (40 s).
prove -property fifo.ast -engine M -orch off
