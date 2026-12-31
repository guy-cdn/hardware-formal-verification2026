# The check, for every mode at once.
source setup.tcl
prove -property {serdes.chk.ast} -engine $ENGINE
