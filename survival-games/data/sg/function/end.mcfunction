# ============================================================
# sg:end
# Called by: sg:state/break/tick
# Executor:  Server
#
# Final bonus, cleanup, and hand-off to MAIN.
# ============================================================

# most kills over the whole game (needs at least 1 kill)
scoreboard players set #max sg.temp 0
scoreboard players operation #max sg.temp > @a[tag=!admin] sg.stats.kills
execute if score #max sg.temp matches 1.. as @a[tag=!admin] if score @s sg.stats.kills = #max sg.temp run function main:api/give_points {points:30,reason:"Most kills"}

# clear countdowns on the loaded chests. Unloaded ones refill when they
# next load in a game, because ?chest_gen changes every round.
execute as @e[type=minecraft:marker,tag=sg.chest.ready] at @s run function sg:chest/refill

function sg:box/forceload_remove with storage sg:config box
tag @a remove sg.alive
tag @a remove sg.dropping
kill @e[type=minecraft:item]
kill @e[type=minecraft:arrow]

function main:api/end_game
