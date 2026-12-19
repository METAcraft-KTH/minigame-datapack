# ============================================================
# bingo:on/player/death
# Called by: main:private/call/death
# Executor:  Player who died
#
# Keep inventory and instant respawn do the rest. Redraw the
# board in case respawning dropped the post effects.
# ============================================================

execute if entity @s[tag=bingo.player] run function bingo:board/render
