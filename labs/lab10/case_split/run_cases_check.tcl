# Do the cases cover every behavior of the environment? Prove that one
# of the case conditions always holds, with only the environment's own
# assumptions (here: asm_mode). The list below forgets one case.
source setup.tcl
set cases {}
for {set k 1} {$k < 4} {incr k} { lappend cases "mode == 2'd$k" }
assert -name complete [join $cases " || "]
prove -property {*complete}
