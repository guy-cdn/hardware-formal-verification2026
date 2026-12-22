# Attempt 3: counter abstraction.
analyze -sv09 test.v
elaborate -top test -disable_auto_bbox
clock clk
reset rst

# Keep the values the design compares counter with (its critical values),
# in order; between two critical values, counter may stay any number of
# cycles.
abstract -counter counter

# Show the critical values Jasper found.
abstract -counter -list

# Proven: every path to FFFFFFFF passes FFFF.
prove -property test.ast
