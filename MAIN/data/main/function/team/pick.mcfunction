# ============================================================
# Called by: main:team/tick, main:team/lock
# Executor:  Player who used /trigger main.team_pick
# 
# main.team_pick values (same as main.team):
#   1 = KTH, not Data   (tag group.kth.notdata)
#   2 = KTH Data        (tag group.kth.data)
#   3 = LTU             (tag group.ltu)
#   4 = LTH             (tag group.lth)
#   5 = Others          (tag group.others)
# 
# ============================================================

execute if score @s main.team_pick matches 1..5 run function main:team/clear

execute if score @s main.team_pick matches 1 run tag @s add group.kth.notdata
execute if score @s main.team_pick matches 1 run tellraw @s ["You joined ",{text:"KTH (not Data)",color:"#1954a6"},"!"]

execute if score @s main.team_pick matches 2 run tag @s add group.kth.data
execute if score @s main.team_pick matches 2 run tellraw @s ["You joined ",{text:"KTH Data",color:"#e83d84"},"!"]

execute if score @s main.team_pick matches 3 run tag @s add group.ltu
execute if score @s main.team_pick matches 3 run tellraw @s ["You joined ",{text:"LTU",color:"#00a9e0"},"!"]

execute if score @s main.team_pick matches 4 run tag @s add group.lth
execute if score @s main.team_pick matches 4 run tellraw @s ["You joined ",{text:"LTH",color:"#e57200"},"!"]

execute if score @s main.team_pick matches 5 run tag @s add group.others
execute if score @s main.team_pick matches 5 run tellraw @s ["You joined ",{text:"Others",color:"gray"},"!"]

execute if score @s main.team_pick matches 1..5 run scoreboard players operation @s main.team = @s main.team_pick
scoreboard players reset @s main.team_pick
