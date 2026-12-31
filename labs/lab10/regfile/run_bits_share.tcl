# All 32 asserts with lemma sharing: what the engine learns while proving
# one assert is reused for the others. One job, so the asserts are
# proven one after the other, each with the lemmas of those before it.
# For the comparison: set SHARE 0 before sourcing this script.
set SPLIT 1
source setup.tcl
if {![info exists SHARE]} { set SHARE 1 }
set_prove_invariants_import [expr {$SHARE ? "on" : "off"}]
set_proofgrid_manager on
prove -property {*g_bit*} -engine $ENGINE -per_property_time_limit 0 -per_engine_max_jobs 1
