# Example 3: prove the whole assert assuming the 8 per-bit asserts.
# Expect: a proven.
set TOP eq3; set DEFINE CHECK_WHOLE
source setup.tcl
prove -all
