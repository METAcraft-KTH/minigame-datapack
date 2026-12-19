# ============================================================
# bingo:on/gametick
# Called by: main:private/call/gametick
# Executor:  Server
#
# Items are picked up in bingo:events/inventory_changed.
# ============================================================

scoreboard players remove ?time_left bingo.timer 1
execute if score ?time_left bingo.timer matches 24000 run function bingo:open
execute if score ?time_left bingo.timer matches ..0 run return run function bingo:end

scoreboard players operation #sec bingo.temp = ?time_left bingo.timer
scoreboard players operation #sec bingo.temp %= #20 main.const
execute if score #sec bingo.temp matches 0 run function bingo:hud
