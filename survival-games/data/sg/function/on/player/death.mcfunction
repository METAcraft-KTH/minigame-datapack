# ============================================================
# sg:on/player/death
# Called by: main:private/call/death
# Executor:  Player who died (already respawned at the box spot)
#
# Killer: @a[tag=on.attacker]
# Dead players spectate until the next round.
# ============================================================

gamemode spectator @s
tag @s remove sg.dropping
execute unless entity @s[tag=sg.alive] run return 0
tag @s remove sg.alive

# only deaths during the fight count
execute unless score ?phase sg.state matches 1 run return 0

execute if entity @a[tag=on.attacker] run tellraw @a ["",{selector:"@s",color:"red"},{text:" was eliminated by ",color:"gray"},{selector:"@a[tag=on.attacker]",color:"red"}]
execute unless entity @a[tag=on.attacker] run tellraw @a ["",{selector:"@s",color:"red"},{text:" was eliminated",color:"gray"}]

execute as @a[tag=on.attacker] run scoreboard players add @s sg.stats.kills 1
execute as @a[tag=on.attacker] run function main:api/give_points {points:20,reason:"Eliminated a player"}
execute as @a[tag=sg.alive] run function main:api/give_points {points:5,reason:"Outlived a player"}
