# ============================================================
# mingle:cp/disable_all
# Called by: mingle:on/introstart, mingle:state/ingame_wait/enter
# Executor:  Server
#
# Disables every control point: bedrock under it kills the beacon beam.
# ============================================================

tag @e[type=minecraft:marker,tag=mingle.cp] add mingle.cp.disabled
execute at @e[type=minecraft:marker,tag=mingle.cp] run setblock ~ ~-1 ~ minecraft:bedrock
