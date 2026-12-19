# ============================================================
# sg:box/forceload_add
# Called by: sg:on/introstart
# Executor:  Server
# Macro args: storage sg:config box {x,y,z}
#
# Keeps the box's chunks loaded so /fill works in every round,
# even on the tick MAIN teleports players there.
# ============================================================

$execute positioned $(x) $(y) $(z) run forceload add ~-24 ~-24 ~24 ~24
