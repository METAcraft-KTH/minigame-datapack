# ============================================================
# bingo:events/changed_dimension
# Called by: advancement bingo:changed_dimension
# Executor:  Player who changed dimension
#
# Redraws the board in case the dimension change dropped it.
# ============================================================

advancement revoke @s only bingo:changed_dimension
execute unless score ?superstate main.state matches 3 run return 0
execute if entity @s[tag=bingo.player] run function bingo:board/render
