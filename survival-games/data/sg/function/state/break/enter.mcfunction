# ============================================================
# sg:state/break/enter
# Called by: sg:state/play/tick
# Executor:  Server
#
# Announces the round result, then waits #break_ticks (10 s).
# ============================================================

scoreboard players set ?phase sg.state 2
scoreboard players set ?phase_timer sg.timer 0
gamerule pvp false
effect clear @a minecraft:glowing
tag @a remove sg.dropping

execute store result score #alive sg.temp if entity @a[tag=sg.alive]
title @a times 5 60 15

# last one standing
execute if score #alive sg.temp matches 1 as @a[tag=sg.alive] run function sg:player/win

# time's up with several left: no winner
execute if score #alive sg.temp matches 2.. run title @a title {text:"Time's up!",color:"gold"}
execute if score #alive sg.temp matches 2.. run title @a subtitle ["",{score:{name:"#alive",objective:"sg.temp"},color:"green"}," players survived"]
execute if score #alive sg.temp matches 2.. run tellraw @a ["",{text:"Time's up! Survivors: ",color:"gold"},{selector:"@a[tag=sg.alive]"}]

execute if score #alive sg.temp matches 0 run title @a title {text:"Round over",color:"gold"}
