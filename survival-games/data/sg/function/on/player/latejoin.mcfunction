# ============================================================
# sg:on/player/latejoin
# Called by: main:private/call/latejoin
# Executor:  Player who joined after game start
#
# Spectates now, plays from the next round (sg:state/prep/enter
# makes everyone online alive).
# ============================================================

tag @s remove sg.alive
gamemode spectator @s
scoreboard players add @s sg.stats.kills 0
scoreboard players add @s sg.stats.wins 0
tellraw @s {text:"A round is in progress. You'll join at the start of the next round.",color:"yellow"}
