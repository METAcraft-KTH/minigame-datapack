# ============================================================
# Called by: main:superstate/1/tick (each tick, while ?vote_open is 1)
# Executor:  Server
#
# Shows each game's vote count on everyone's actionbar, in grid
# order. Games without votes are left out. Colors MUST match
# name.color in main:game all (see _load).
# ============================================================

data modify storage main:temp votes set value [""]

execute store result score #votes_1 main.temp if entity @a[scores={main.vote=1}]
execute if score #votes_1 main.temp matches 1.. run data modify storage main:temp votes append value [" ",{score:{name:"#votes_1",objective:"main.temp"},color:"red"}]

execute store result score #votes_2 main.temp if entity @a[scores={main.vote=2}]
execute if score #votes_2 main.temp matches 1.. run data modify storage main:temp votes append value [" ",{score:{name:"#votes_2",objective:"main.temp"},color:"gold"}]

execute store result score #votes_3 main.temp if entity @a[scores={main.vote=3}]
execute if score #votes_3 main.temp matches 1.. run data modify storage main:temp votes append value [" ",{score:{name:"#votes_3",objective:"main.temp"},color:"yellow"}]

execute store result score #votes_4 main.temp if entity @a[scores={main.vote=4}]
execute if score #votes_4 main.temp matches 1.. run data modify storage main:temp votes append value [" ",{score:{name:"#votes_4",objective:"main.temp"},color:"green"}]

execute store result score #votes_5 main.temp if entity @a[scores={main.vote=5}]
execute if score #votes_5 main.temp matches 1.. run data modify storage main:temp votes append value [" ",{score:{name:"#votes_5",objective:"main.temp"},color:"dark_aqua"}]

execute store result score #votes_6 main.temp if entity @a[scores={main.vote=6}]
execute if score #votes_6 main.temp matches 1.. run data modify storage main:temp votes append value [" ",{score:{name:"#votes_6",objective:"main.temp"},color:"aqua"}]

execute store result score #votes_7 main.temp if entity @a[scores={main.vote=7}]
execute if score #votes_7 main.temp matches 1.. run data modify storage main:temp votes append value [" ",{score:{name:"#votes_7",objective:"main.temp"},color:"blue"}]

execute store result score #votes_8 main.temp if entity @a[scores={main.vote=8}]
execute if score #votes_8 main.temp matches 1.. run data modify storage main:temp votes append value [" ",{score:{name:"#votes_8",objective:"main.temp"},color:"dark_purple"}]

execute store result score #votes_9 main.temp if entity @a[scores={main.vote=9}]
execute if score #votes_9 main.temp matches 1.. run data modify storage main:temp votes append value [" ",{score:{name:"#votes_9",objective:"main.temp"},color:"light_purple"}]

title @a actionbar ["",{text:"Press ",color:"white"},{keybind:"key.inventory",color:"white"},{text:" to vote →",color:"white"},{storage:"main:temp",nbt:"votes",interpret:true}]
