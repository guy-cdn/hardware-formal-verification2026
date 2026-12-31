# All 32 asserts with lemma sharing: what engine N learns while proving
# one assert is reused for the others.
set SPLIT 1
source setup.tcl
set_prove_invariants_import on
set_proofgrid_manager on
prove -property {*g_bit*} -engine N -per_property_time_limit 0
