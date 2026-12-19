# ============================================================
# mingle:on/player/rejoin
# Called by: main:private/call/rejoin
# Executor:  Player who rejoined the server
# ============================================================

execute unless score @s main.iwashere matches 1 run return 0

execute if score ?phase mingle.state matches 1 as @s[tag=!admin,tag=!mingle.dead] run gamemode adventure
execute unless score ?phase mingle.state matches 1 as @s[tag=!admin] run gamemode spectator
