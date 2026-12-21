# Proving a_done with a stopat, and modeling what we know about the
# removed logic.
analyze -sv09 job.v
# Keep the hash in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

stopat cycles_needed

# The real design computes only 1 to 8; both assumptions are proven in
# run_prove_assumptions.tcl.
assume -name needed_min {cycles_needed >= 1}
assume -name needed_max {cycles_needed <= 8}

# Proven, quickly.
prove -property job.a_done
