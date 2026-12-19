# ============================================================
# craft:on/player/latejoin
# Called by: main:private/call/latejoin
# Executor:  Player who joined after game start
# ============================================================

execute if entity @s[tag=admin] run return 0
gamemode survival @s
spawnpoint @s 60000 100 60004
tp @s 60000 100 60004 180 0
