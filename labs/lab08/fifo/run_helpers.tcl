# Strengthening: proving a_full with helpers.
analyze -sv09 fifo.v fifo_prop.v
elaborate -top fifo
clock clk
reset rst

# Prove the helpers.
prove -property {*a_count *a_vld}

# With the helpers proven, a_full is inductive.
prove -property {*a_full} -with_proven -engine Hps -orchestration off
