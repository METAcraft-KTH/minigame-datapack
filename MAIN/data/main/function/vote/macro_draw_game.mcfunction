# ============================================================
# Called by: main:vote/render, with a main:game pool entry
# Executor:  Player to draw the vote grid for
# 
# ============================================================

$item replace entity @s inventory.$(slot) with minecraft:$(color)_dye[item_name=$(name),lore=$(lore),custom_data={main_vote_item:1b}]
$data modify storage main:temp multiplier.slot set value $(slot)
function main:vote/macro_add_multiplier with storage main:temp multiplier
