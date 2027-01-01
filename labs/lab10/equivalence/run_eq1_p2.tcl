# Example 1: prove P2 assuming P1. Expect: a2 proven.
set TOP eq1; set DEFINE CHECK_P2
source setup.tcl
prove -all
