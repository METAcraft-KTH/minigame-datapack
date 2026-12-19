# ============================================================
# sg:admin/remove_chest
# Called by: an admin, by hand
# Executor:  Admin player within 3 blocks of the chest
#
# Removes the nearest chest marker, its chest and its timer text.
# ============================================================

execute as @n[type=minecraft:marker,tag=sg.chest,distance=..3] at @s run function sg:chest/delete
