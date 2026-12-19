# ============================================================
# sg:chest/delete
# Called by: sg:admin/remove_chest
# Executor:  Chest marker, at itself
# ============================================================

data remove block ~ ~ ~ Items
setblock ~ ~ ~ minecraft:air
execute positioned ~ ~1.1 ~ run kill @n[type=minecraft:text_display,tag=sg.chest_timer,distance=..0.5]
kill @s
