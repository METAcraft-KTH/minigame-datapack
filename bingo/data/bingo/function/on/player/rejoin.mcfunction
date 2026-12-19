# ============================================================
# bingo:on/player/rejoin
# Called by: main:private/call/rejoin
# Executor:  Player who reconnected (including first-time joiners)
# ============================================================

execute unless entity @s[tag=bingo.player] run return 0
execute if score ?time_left bingo.timer matches ..24000 run gamemode survival @s
function bingo:board/render
