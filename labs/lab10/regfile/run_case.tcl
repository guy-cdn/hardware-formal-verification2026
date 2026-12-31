# Case splitting: one case, idx == 5.
set SPLIT 0
source setup.tcl
assume -name case_5 {chk.idx == 3'd5}
prove -property {regfile.chk.ast} -engine $ENGINE
