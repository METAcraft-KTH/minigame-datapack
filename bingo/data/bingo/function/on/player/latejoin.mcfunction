# ============================================================
# bingo:on/player/latejoin
# Called by: main:private/call/latejoin
# Executor:  Player who joined after game start
#
# Late joiners play too, starting from the cage.
# ============================================================

execute if entity @s[tag=admin] run return 0
tag @s add bingo.player
function main:util/reset_player
execute if score ?time_left bingo.timer matches ..24000 run gamemode survival @s
spawnpoint @s 850 107 -11930
tp @s 850 107 -11930
function bingo:board/render
