analyze -sv09 fifo.v fifo_prop_split.v fifo_prop_free.v
elaborate
reset rst
clock clk

# Both checkers are bound to the same fifo: chk_split (one assert per
# entry) and chk_free (one assert, free index idx).
# Expected: every assert fails. The shortest counterexamples:
#   chk_free.a_vld              10 cycles (idx = 0 in the failing cycle)
#   chk_split.g_entry[0].a_vld  10 cycles
#   chk_split.g_entry[i].a_vld  10 + i cycles
# For the shortest counterexample, prove one assert at a time with
#   prove -property <name> -engine B
prove -all
