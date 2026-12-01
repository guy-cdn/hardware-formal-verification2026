analyze -sv09 fifo.v ../fifo/fifo_prop_split.v ../fifo/fifo_prop_free.v
elaborate
reset rst
clock clk

# Example 1 on the FIXED fifo: the checkers of ../fifo (chk_split, one
# assert per entry; chk_free, one assert with the free index idx).
# Expected: every assert is proven -- the 8 per-entry asserts and the
# free-variable a_vld.
prove -all
