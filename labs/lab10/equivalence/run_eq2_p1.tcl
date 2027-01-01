# Example 2: prove P1 assuming P2, P3 and P4. Expect: a1 proven.
set TOP eq2; set DEFINE CHECK_P1
source setup.tcl
prove -all
