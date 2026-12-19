# ============================================================
# Called by: main:superstate/5/rank/next
# Executor:  The player or group marker to print
# ============================================================

tellraw @a ["",{score:{name:"#place",objective:"main.temp"}},". ",{selector:"@s",color:"yellow"}," - ",{score:{name:"@s",objective:"main.temp.stat"},color:"aqua"}," ⭐"]
tag @s remove main.rank.todo
scoreboard players add #count main.temp 1
