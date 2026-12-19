# ============================================================
# spleef:on/player/latejoin
# Called by: main:private/call/latejoin
# Executor:  Player who joined after game start
# ============================================================

tag @s remove spleef.alive
gamemode spectator @s
tp @s 30021 40 50021
tellraw @s {text:"Everything Spleef is in progress. You are spectating for now.",color:"yellow"}
