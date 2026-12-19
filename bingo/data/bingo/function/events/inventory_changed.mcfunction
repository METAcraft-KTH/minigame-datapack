# ============================================================
# bingo:events/inventory_changed
# Called by: advancement bingo:inventory_changed
# Executor:  Player whose inventory changed
# ============================================================

advancement revoke @s only bingo:inventory_changed
execute unless score ?superstate main.state matches 3 run return 0
execute unless entity @s[tag=bingo.player] run return 0
function bingo:board/foreach {fn:"bingo:check"}
