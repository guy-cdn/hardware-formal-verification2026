# Example 1: prove P2 and P3 assuming P1.
# Expect: a2 proven; a3 fails (CEX of length 2): P3 is not equivalent.
set TOP eq1; set DEFINE ""
source setup.tcl
prove -all
