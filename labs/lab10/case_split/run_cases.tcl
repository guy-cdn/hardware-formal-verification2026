# Case splitting: one run per mode. Assumptions are global in a run,
# so each case starts from a clean setup.
for {set k 0} {$k < 4} {incr k} {
  source setup.tcl
  assume -name case_$k "mode == 2'd$k"
  prove -property {serdes.chk.ast} -engine $ENGINE
}
