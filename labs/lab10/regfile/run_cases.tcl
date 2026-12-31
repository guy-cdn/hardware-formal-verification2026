# Case splitting: one run per value of idx. Assumptions are global in a
# run, so each case starts from a clean setup.
set SPLIT 0
for {set k 0} {$k < 32} {incr k} {
  source setup.tcl
  assume -name case_$k "chk.idx == 5'd$k"
  prove -property {regfile.chk.ast} -engine N
}
