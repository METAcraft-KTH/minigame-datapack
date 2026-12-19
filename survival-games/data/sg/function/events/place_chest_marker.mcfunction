# ============================================================
# sg:events/place_chest_marker
# Called by: advancement sg:place_chest_marker (an sg:admin/eggs egg
#            was used on a block; the marker already exists)
# Executor:  Player who used the egg
#
# Works in any superstate, so the map can be set up outside games.
# ============================================================

advancement revoke @s only sg:place_chest_marker

# "positioned as" (not "at") keeps the player's rotation for the chest's facing
execute rotated as @s as @e[type=minecraft:marker,tag=sg.chest.new] positioned as @s run function sg:chest/init
