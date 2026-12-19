# ============================================================
# bingo:check
# Called by: bingo:board/foreach (from events/inventory_changed)
# Executor:  A bingo player whose inventory changed
# Macro args: a cell entry
# ============================================================

$execute if entity @s[tag=bingo.got_$(id)] run return 0
$execute if items entity @s container.* $(item) run return run function bingo:collect with storage bingo:tmp todo[0]
$execute if items entity @s weapon.offhand $(item) run return run function bingo:collect with storage bingo:tmp todo[0]
$execute if items entity @s armor.head $(item) run return run function bingo:collect with storage bingo:tmp todo[0]
