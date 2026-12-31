# Common setup. Before sourcing: set W for the word width (default
# 64) and ENGINE for the engine (default M).
clear -all
analyze -sv09 serdes.v sd_check.sv
if {![info exists W]} { set W 64 }
if {![info exists ENGINE]} { set ENGINE M }
elaborate -top serdes -disable_auto_bbox -no_preconditions -parameter W $W
clock clk
reset rst
set_prove_orchestration off
