# ============================================================
# spleef:round/start
# Called by: spleef:on/gamestart, spleef:state/break/tick
# Executor:  Server
#
# Puts every non-admin back on the top floor (dead players
# too) and starts the 10 second grace period.
# ============================================================

scoreboard players add ?round spleef.state 1

# round 1's map was placed during the intro
execute if score ?round spleef.state matches 2.. run function spleef:map/place

tag @a[tag=!admin] add spleef.alive
gamemode adventure @a[tag=!admin]
tp @a[tag=!admin] 30021 31 50021

# wind charges sit in the last slot, so mode items (given with /give) land in the first
clear @a[tag=!admin]
item replace entity @a[tag=!admin] hotbar.8 with wind_charge 5

# no damage (arrows, punches), no hunger, and the lower floors are dark
# (re-given every round, since dying clears effects)
effect give @a[tag=!admin] resistance infinite 4 true
effect give @a[tag=!admin] saturation infinite 0 true
effect give @a[tag=!admin] night_vision infinite 0 true

title @a times 0 25 5
title @a title ["",{text:"Round ",color:"gold",bold:1b},{score:{name:"?round",objective:"spleef.state"},color:"gold",bold:1b},{text:"/3",color:"gold",bold:1b}]

scoreboard players set ?phase spleef.state 0
scoreboard players set ?timer spleef.timer 200
