# ============================================================
# mingle:cp/enable_random
# Called by: mingle:state/ingame_run/enter
# Executor:  Server
# Macro args: {n:<int>} how many control points to enable
#
# Enables n random control points: beacon under each one.
# Assumes all control points are disabled beforehand.
# ============================================================

$tag @e[type=minecraft:marker,tag=mingle.cp,sort=random,limit=$(n)] remove mingle.cp.disabled
execute at @e[type=minecraft:marker,tag=mingle.cp,tag=!mingle.cp.disabled] run setblock ~ ~-1 ~ minecraft:beacon
