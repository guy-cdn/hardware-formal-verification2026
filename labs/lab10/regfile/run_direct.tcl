# The check as one assert: slow.
set SPLIT 0
source setup.tcl
prove -property {regfile.chk.ast} -engine $ENGINE
