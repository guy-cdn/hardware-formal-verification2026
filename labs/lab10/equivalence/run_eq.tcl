# Property equivalence: for each example, two runs. Each set of
# properties is proven assuming the other. The eq modules have no logic
# and no reset signal (every signal but the clock is a free input), so
# we tell the tool there is no reset with reset -none.
proc check_pair {top define} {
  clear -all
  analyze -sv09 {*}$define $top.sv
  elaborate -top $top -disable_auto_bbox
  clock clk
  reset -none
  set_prove_orchestration off
  prove -all
}
foreach {top one} {eq1 CHECK_P1 eq2 CHECK_P1 eq3 CHECK_WHOLE} {
  puts "\n=== $top: $one ==="
  check_pair $top "+define+$one"
  puts "\n=== $top: the other direction ==="
  check_pair $top ""
}
