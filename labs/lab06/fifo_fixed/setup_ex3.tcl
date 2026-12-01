analyze -sv09 fifo.v fifo_tag_prop.v
elaborate
reset rst
clock clk

# Example 3: follow one push into an empty FIFO, chosen by the tool
# (chk_tag). Expected: a_first proven, c_tag covered.
prove -all
