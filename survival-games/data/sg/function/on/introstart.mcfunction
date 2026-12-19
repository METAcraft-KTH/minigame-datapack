# ============================================================
# sg:on/introstart
# Called by: main:superstate/2/macro_intro (once)
# Executor:  Server
#
# Runs ONCE: 5 ticks into superstate 2.
# ============================================================

# load the box area early, the box itself is built in sg:state/prep/enter
function sg:box/forceload_add with storage sg:config box
