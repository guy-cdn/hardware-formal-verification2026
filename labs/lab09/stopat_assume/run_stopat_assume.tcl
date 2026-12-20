# Removing the complex function, and modeling what we know about it.
analyze -sv09 job.v
# Keep the arithmetic in job.v: no automatic black boxes.
elaborate -top job -disable_auto_bbox
clock clk
reset rst

stopat cycles_needed

# Both assumptions are proven in run_prove_assumptions.tcl.
# The real function computes only 1, 2, 3 or 5. The assumptions also
# allow 4: looser than the function is sound, tighter is not.
assume -name needed_min {cycles_needed >= 1}
assume -name needed_max {cycles_needed <= 5}

# Proven, quickly.
prove -property job.a_done
