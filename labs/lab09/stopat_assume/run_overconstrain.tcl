# What goes wrong with an assumption that is too tight.
analyze -sv09 job.v
# Keep the hash in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

stopat cycles_needed

# Too tight: the real design also computes 6, 7 and 8.
assume -name needed_min   {cycles_needed >= 1}
assume -name needed_max_5 {cycles_needed <= 5}

# "A job ends within 5 cycles" is false on the real design (jobs of 6
# to 8 cycles), but proven here: the assumption hides those jobs.
assert -name a_done_5 {1 ##1 $rose(busy) |-> ##[1:5] !busy}
prove -property a_done_5
