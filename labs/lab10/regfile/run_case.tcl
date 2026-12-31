# Case splitting: one case, idx == 13.
set SPLIT 0
source setup.tcl
assume -name case_13 {chk.idx == 5'd13}
prove -property {regfile.chk.ast} -engine N
