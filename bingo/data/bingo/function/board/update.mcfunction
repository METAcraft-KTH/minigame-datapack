# ============================================================
# bingo:board/update
# Called by: bingo:collect
# Executor:  The player who just got the item (already tagged)
# Macro args: {id:"00",old:"<label before>",new:"<label now>"}
#
# Swaps one cell's number for every player, and crosses it
# out for @s. Removing a label nobody has ("0") just fails.
# ============================================================

$posteffect remove @a[tag=bingo.player] hexathlon_bingo:item/$(old)_$(id)
$posteffect add @s hexathlon_bingo:item/crossed_out_$(id)
$posteffect add @a[tag=bingo.player,tag=!bingo.got_$(id)] hexathlon_bingo:item/$(new)_$(id)
