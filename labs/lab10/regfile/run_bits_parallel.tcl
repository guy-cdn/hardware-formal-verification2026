# All 32 asserts, in parallel: up to 32 jobs at a time.
set SPLIT 1
source setup.tcl
set_proofgrid_manager on
prove -property {*g_bit*} -engine $ENGINE -per_property_time_limit 0 -per_engine_max_jobs 32
