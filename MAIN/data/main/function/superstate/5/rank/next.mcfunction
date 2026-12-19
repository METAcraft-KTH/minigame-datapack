# ============================================================
# Called by: main:superstate/5/rank/start, itself
# Executor:  Server
#
# Prints everyone tied for the highest main.temp.stat left,
# then recurses until nobody is tagged main.rank.todo.
# ============================================================

scoreboard players set #max main.temp -2147483648
scoreboard players operation #max main.temp > @e[tag=main.rank.todo] main.temp.stat

# place = how many were printed before + 1, shared by everyone tied
scoreboard players operation #place main.temp = #count main.temp
scoreboard players add #place main.temp 1

execute as @e[tag=main.rank.todo] if score @s main.temp.stat = #max main.temp run function main:superstate/5/rank/row

execute if entity @e[tag=main.rank.todo,limit=1] run function main:superstate/5/rank/next
