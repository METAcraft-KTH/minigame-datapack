# ============================================================
# sg:chest/refill
# Called by: sg:chest/init, sg:chest/tick, sg:chest/count, sg:end
# Executor:  Chest marker, at itself
#
# Replaces the chest with a fresh one whose loot isn't rolled yet
# (it rolls when someone opens it).
# ============================================================

tag @s remove sg.chest.counting
scoreboard players reset @s sg.timer
scoreboard players operation @s sg.gen = ?chest_gen sg.state

# empty it first so nothing spills when it's removed
data remove block ~ ~ ~ Items
setblock ~ ~ ~ minecraft:air
function sg:chest/place with entity @s data

execute positioned ~ ~1.1 ~ run data modify entity @n[type=minecraft:text_display,tag=sg.chest_timer,distance=..0.5] text set value ""
