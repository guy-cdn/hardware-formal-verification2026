# Do the cases cover every behavior of the environment? Prove that one
# of the case conditions always holds, with only the environment's own
# assumptions (here: asm_idx). The list below forgets one case.
set SPLIT 0
source setup.tcl
set cases {}
for {set k 1} {$k < 32} {incr k} { lappend cases "chk.idx == 5'd$k" }
assert -name complete [join $cases " || "]
prove -property {*complete}
