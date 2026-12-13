# ============================================================
# Called by: main:team/tick
# Executor:  Player who used /trigger main.team_pick
# 
# main.team_pick values:
#   1 = Data
#   2 = IT
#   3 = Random (assigned in main:team/lock)
# 
# ============================================================

# clear the old group first, so a player only ever has one of the two tags
execute if score @s main.team_pick matches 1..3 run tag @s remove main.data
execute if score @s main.team_pick matches 1..3 run tag @s remove main.it

execute if score @s main.team_pick matches 1 run tag @s add main.data
execute if score @s main.team_pick matches 1 run tellraw @s ["You joined team ",{text:"Data",color:"#e83d84"},"!"]

execute if score @s main.team_pick matches 2 run tag @s add main.it
execute if score @s main.team_pick matches 2 run tellraw @s ["You joined team ",{text:"IT",color:"#cc99ff"},"!"]

execute if score @s main.team_pick matches 3 run tellraw @s ["You'll be placed on a ",{text:"random",color:"yellow"}," team when the next game starts."]

execute if score @s main.team_pick matches 1..3 run scoreboard players operation @s main.team = @s main.team_pick
scoreboard players reset @s main.team_pick
