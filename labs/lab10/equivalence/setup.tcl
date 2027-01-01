# Common setup for the property equivalence checks. Before sourcing:
# set TOP (eq1, eq2 or eq3) and DEFINE (a define, or "" for none).
# The eq modules have no logic and no reset signal (every signal but
# the clock is a free input), so we tell the tool there is no reset
# with reset -none.
clear -all
if {$DEFINE eq ""} {
  analyze -sv09 $TOP.sv
} else {
  analyze -sv09 +define+$DEFINE $TOP.sv
}
elaborate -top $TOP -disable_auto_bbox -no_preconditions
clock clk
reset -none
set_prove_orchestration off
