# ============================================================
# sg:box/build
# Called by: sg:state/prep/enter
# Executor:  Server
# Macro args: storage sg:config box {x,y,z}
#
# Builds the 49x6x49 glass box (floor at y-1, ceiling at y+4)
# and spreads the alive players over its floor.
# 49*6*49 = 14406 blocks, under the 32768 max_block_modifications.
# ============================================================

$execute positioned $(x) $(y) $(z) run fill ~-24 ~-1 ~-24 ~24 ~4 ~24 minecraft:glass hollow
# center first, so nobody stays outside the box if spreadplayers fails
$tp @a[tag=sg.alive] $(x) $(y) $(z)
# "under y" searches down from y+1 and lands on the floor at y-1, so players stand at y
$spreadplayers $(x) $(z) 3 22 under $(y) false @a[tag=sg.alive]
