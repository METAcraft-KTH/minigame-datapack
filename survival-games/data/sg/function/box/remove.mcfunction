# ============================================================
# sg:box/remove
# Called by: sg:state/play/enter
# Executor:  Server
# Macro args: storage sg:config box {x,y,z}
# ============================================================

$execute positioned $(x) $(y) $(z) run fill ~-24 ~-1 ~-24 ~24 ~4 ~24 minecraft:air replace minecraft:glass
