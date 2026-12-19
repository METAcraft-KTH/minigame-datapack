# ============================================================
# Called by: main:vote/macro_draw_game
# Executor:  Player to draw the vote grid for
# Macro args: storage main:temp multiplier (see main:util/get_multiplier), plus {slot}
# The text is in item_modifier/vote_multiplier/<round>.json.
#
# Adds the round's ⭐ multiplier to the bottom of a game icon's tooltip.
#
# ============================================================

$item modify entity @s inventory.$(slot) main:vote_multiplier/$(round)
