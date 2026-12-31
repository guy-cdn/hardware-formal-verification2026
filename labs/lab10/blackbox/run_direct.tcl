# The consistency check, with the mixer built.
clear -all
analyze -sv09 mixer.v rf_top.v ../regfile/regfile.v ../regfile/rf_check.sv
elaborate -top rf_top -disable_auto_bbox -no_preconditions
clock clk
reset rst
set_prove_orchestration off
prove -property {rf_top.rf.chk.ast} -engine M
