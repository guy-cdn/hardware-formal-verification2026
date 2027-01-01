# Example 2: prove the whole assert assuming the 8 per-bit asserts.
# Expect: a proven.
set TOP eq2; set DEFINE CHECK_WHOLE
source setup.tcl
prove -all
