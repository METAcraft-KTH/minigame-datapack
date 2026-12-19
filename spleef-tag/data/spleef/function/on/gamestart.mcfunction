# ============================================================
# spleef:on/gamestart
# Called by: main:private/call/gamestart (once)
# Executor:  Server
#
# Players are already on the top floor in adventure mode.
# ============================================================

gamerule fall_damage false

scoreboard players reset * spleef.stats.time
tag @a remove spleef.alive
spawnpoint @a[tag=!admin] 30021 40 50021

scoreboard players set ?round spleef.state 0
function spleef:round/start
