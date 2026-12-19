# ============================================================
# sg:box/forceload_remove
# Called by: sg:end
# Executor:  Server
# Macro args: storage sg:config box {x,y,z}
# ============================================================

$execute positioned $(x) $(y) $(z) run forceload remove ~-24 ~-24 ~24 ~24
