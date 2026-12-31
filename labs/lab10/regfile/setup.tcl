# Common setup. Before sourcing: set SPLIT 1 for the per-bit asserts;
# set D to change the depth of the write queue (default 2);
# TEMPORARY: set SB 1 for the scoreboard variant (regfile_sb.v).
clear -all
set RF [expr {[info exists SB] && $SB ? "regfile_sb.v" : "regfile.v"}]
if {[info exists SPLIT] && $SPLIT} {
  analyze -sv09 +define+SPLIT $RF rf_check.sv
} else {
  analyze -sv09 $RF rf_check.sv
}
if {![info exists D]} { set D 2 }
elaborate -top regfile -disable_auto_bbox -no_preconditions -parameter D $D
clock clk
reset rst
set_prove_orchestration off
