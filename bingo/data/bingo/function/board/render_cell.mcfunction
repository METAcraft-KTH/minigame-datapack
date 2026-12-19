# ============================================================
# bingo:board/render_cell
# Called by: bingo:board/foreach (from bingo:board/render)
# Executor:  A bingo player
# Macro args: a cell entry
#
# Crossed out if @s has it, else how many players have it.
# ============================================================

$execute if entity @s[tag=bingo.got_$(id)] run return run posteffect add @s hexathlon_bingo:item/crossed_out_$(id)
$scoreboard players set #n bingo.temp $(n)
$execute if score #n bingo.temp matches 1.. run posteffect add @s hexathlon_bingo:item/$(label)_$(id)
