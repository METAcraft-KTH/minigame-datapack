# ============================================================
# spleef:splegg/track
# Called by: spleef:state/play/tick
# Executor:  A snowball seen for the first time, at itself
#
# Mounts an invisible item_display on the egg. When the egg
# hits something it's removed, and the tracker is left
# behind without a vehicle (see splegg/tick).
# ============================================================

tag @s add spleef.egg
summon item_display ~ ~ ~ {Tags:["spleef.egg_tracker","spleef.egg_new"]}
ride @e[type=item_display,tag=spleef.egg_new,limit=1] mount @s
tag @e[type=item_display,tag=spleef.egg_new] remove spleef.egg_new
