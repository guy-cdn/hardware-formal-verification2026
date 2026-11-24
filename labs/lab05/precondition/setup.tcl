analyze -sv09 burst.v burst_prop.v
elaborate
reset rst
clock clk

# Step 1 (pos is one bit): d_last proven, c_pre unreachable.
#   The proof is vacuous -- and burst has a bug.
#   Jasper also adds its own precondition cover for d_last to the
#   property table, automatically -- it says the same as c_pre.
# Step 2: in burst_prop.v, declare  reg [1:0] pos;  and rerun:
#   c_pre covered, d_last fails -- the bug appears.
prove -all
