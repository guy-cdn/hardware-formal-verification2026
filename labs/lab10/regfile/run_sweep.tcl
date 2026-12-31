# Temporary: how do the proof times grow with the depth of the queue?
# For each D: the design size, one bit, and the whole assert (2 min max).
# (Jasper's "clock" command hides Tcl's, so the time comes from date.)
proc now {} { return [exec date +%s.%N] }
set results {}
foreach D {2 4 8 16} {
  set SPLIT 1
  source setup.tcl
  puts "=== D = $D: [get_design_info]"
  set t [now]
  prove -property {regfile.chk.g_bit[7].ast} -engine N -time_limit 2m
  set bit "[get_status {regfile.chk.g_bit[7].ast}] in [format %.1f [expr {[now] - $t}]] s"
  set SPLIT 0
  source setup.tcl
  set t [now]
  prove -property {regfile.chk.ast} -engine N -time_limit 2m
  set whole "[get_status regfile.chk.ast] in [format %.1f [expr {[now] - $t}]] s"
  lappend results "D = $D: bit 7 $bit; whole $whole"
}
puts "\n=== SUMMARY"
foreach r $results { puts $r }
