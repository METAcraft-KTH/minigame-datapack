# ============================================================
# spleef:on/player/death
# Called by: main:private/call/death
# Executor:  Player who died (fell below the bottom floor)
# ============================================================

execute unless entity @s[tag=spleef.alive] run return 0
tag @s remove spleef.alive
gamemode spectator @s
clear @s

execute store result score #alive spleef.temp if entity @a[tag=spleef.alive]
tellraw @a ["",{text:"☠ ",color:"gray"},{selector:"@s",color:"red"}," fell! ",{score:{name:"#alive",objective:"spleef.temp"},color:"yellow"}," players left."]

execute as @a[tag=spleef.alive] run function main:api/give_points {points:5,reason:"Outlived a player"}
