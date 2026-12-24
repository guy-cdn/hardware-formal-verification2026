# How an abstraction changes the length of the shortest counterexample.
# a_never says that done never comes. It is false: counter reaches
# FFFFFFFF, and done comes, in cycle 2^32 = 4,294,967,296.
proc setup {} {
  clear -all
  analyze -sv09 test.v
  elaborate -top test -disable_auto_bbox
  clock clk
  reset rst
  assert -name a_never {!done}
}

# 1. The real design: the shortest CEX is far too long for the tool.
setup
prove -property {*a_never} -time_limit 1m

# 2. stopat counter: counter may take any value in any cycle.
setup
stopat counter
prove -property {*a_never} -time_limit 1m

# 3. abstract -counter: only the critical values 0, FFFF and FFFFFFFF
# stay exact.
setup
abstract -counter counter
prove -property {*a_never} -time_limit 1m
