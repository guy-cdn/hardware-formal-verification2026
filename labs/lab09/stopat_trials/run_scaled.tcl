# Trial 2 (scaled): for each candidate, prove a_exact on the full design (1 minute),
# then with a stopat on cycles_needed and no assumptions (1 minute).
# Wanted: no result on the full design, proven with the stopat.
foreach f {s1_bigmem.v s2_bigmix.v s3_mul512.v s4_feedback.v} {
  foreach mode {full stopat} {
    clear -all
    puts "######## $f  $mode"
    analyze -sv09 $f
    elaborate -top job -disable_auto_bbox
    clock clk
    reset rst
    if {$mode eq "stopat"} { stopat cycles_needed }
    prove -property job.a_exact -time_limit 1m
  }
}
