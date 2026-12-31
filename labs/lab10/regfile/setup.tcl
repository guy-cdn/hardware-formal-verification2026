# Common setup. Before sourcing: set SPLIT 1 for the per-bit asserts;
# set D for the depth of the write queue (default 2) and R for the
# length of the credit link (default 40); ENGINE for the engine
# (default M).
clear -all
if {[info exists SPLIT] && $SPLIT} {
  analyze -sv09 +define+SPLIT regfile.v rf_check.sv
} else {
  analyze -sv09 regfile.v rf_check.sv
}
if {![info exists D]} { set D 2 }
if {![info exists R]} { set R 40 }
if {![info exists ENGINE]} { set ENGINE M }
elaborate -top regfile -disable_auto_bbox -no_preconditions \
  -parameter D $D -parameter R $R
clock clk
reset rst
set_prove_orchestration off
