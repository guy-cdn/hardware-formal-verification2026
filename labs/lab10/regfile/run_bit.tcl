# Bit-wise splitting: prove one of the 8 asserts (bit 7).
set SPLIT 1
source setup.tcl
prove -property {regfile.chk.g_bit[7].ast} -engine $ENGINE
