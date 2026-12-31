# Case splitting: one case, mode == 1.
source setup.tcl
assume -name case_1 {mode == 2'd1}
prove -property {serdes.chk.ast} -engine $ENGINE
