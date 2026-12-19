# ============================================================
# sg:state/prep/enter
# Called by: sg:on/gamestart, sg:state/break/tick
# Executor:  Server
#
# Starts a round: everyone online goes into the glass box with
# an elytra for #prep_ticks (15 s).
# ============================================================

scoreboard players set ?phase sg.state 0
scoreboard players set ?phase_timer sg.timer 0
scoreboard players add ?round sg.state 1
# every chest marker refills once per round (sg:chest/tick), even the unloaded ones
scoreboard players add ?chest_gen sg.state 1

gamerule pvp false
kill @e[type=minecraft:item]
kill @e[type=minecraft:arrow]

# everyone online plays this round, including last round's dead
tag @a[tag=!admin] add sg.alive
tag @a[tag=!admin] add sg.dropping
scoreboard players operation @a[tag=sg.alive] sg.round = ?round sg.state
execute store result score ?start_count sg.state if entity @a[tag=sg.alive]
execute as @a[tag=sg.alive] run function sg:player/kit

function sg:box/build with storage sg:config box

title @a times 5 50 10
title @a title [{text:"Round ",color:"gold"},{score:{name:"?round",objective:"sg.state"}}]
title @a subtitle {text:"The glass breaks in 15 seconds",color:"yellow"}
