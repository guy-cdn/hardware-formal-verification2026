# Example 2: prove the 8 per-bit asserts assuming the whole assert.
# Expect: all 8 g_bit[i].a proven.
set TOP eq2; set DEFINE ""
source setup.tcl
prove -all
