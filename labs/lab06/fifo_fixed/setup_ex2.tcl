analyze -sv09 fifo.v fifo_data_prop.v
elaborate
reset rst
clock clk

# Example 2: data integrity, watching one entry k (chk_data).

# Step 1: without the stability assume on k, a_data fails -- a 2-cycle
#   FALSE counterexample (k changes between the push and the pop).
assume -disable fifo.chk_data.m_k_const
prove -property fifo.chk_data.a_data -engine B

# Step 2: hold k constant (a non-deterministic constant) -- a_data is
#   proven.
#   assume -enable fifo.chk_data.m_k_const
#   prove -property fifo.chk_data.a_data
