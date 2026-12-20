# Removing the mixing function, and modeling what we know about it.
analyze -sv09 job.v
# -bbox_mod keeps Jasper from black-boxing the 64-bit % in job.v.
elaborate -top job -bbox_mod 1000
clock clk
reset rst

stopat cycles_needed

# The real function computes a value in 1..7.
assume -name needed_min {cycles_needed >= 1}
assume -name needed_max {cycles_needed <= 7}

# Proven, quickly.
prove -property job.a_done
