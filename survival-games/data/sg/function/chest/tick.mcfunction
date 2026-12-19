# ============================================================
# sg:chest/tick
# Called by: sg:on/gametick
# Executor:  Server
#
# Only markers in loaded chunks run, so a far-away countdown pauses
# until a player comes near. That's fine: nobody can loot it meanwhile.
# ============================================================

# new round (or first time loaded this round): fresh chest
execute as @e[type=minecraft:marker,tag=sg.chest.ready] unless score @s sg.gen = ?chest_gen sg.state at @s run function sg:chest/refill

# loot generated (LootTable is gone once a player opens it, or the chest is missing): start the countdown
execute as @e[type=minecraft:marker,tag=sg.chest.ready,tag=!sg.chest.counting] at @s unless data block ~ ~ ~ LootTable run function sg:chest/start_countdown

execute as @e[type=minecraft:marker,tag=sg.chest.counting] at @s run function sg:chest/count
