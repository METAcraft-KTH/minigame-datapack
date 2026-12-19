# ============================================================
# sg:player/kit
# Called by: sg:state/prep/enter
# Executor:  Player starting a round
# ============================================================

function main:util/reset_player
effect give @s minecraft:instant_health 1 10 true
effect give @s minecraft:saturation 1 10 true

# Bound so it can't be stashed for later, vanishes if they die mid-air,
# and cancels fall damage while worn, so a bad landing doesn't kill.
item replace entity @s armor.chest with minecraft:elytra[unbreakable={},enchantments={binding_curse:1,vanishing_curse:1},attribute_modifiers=[{type:"minecraft:fall_damage_multiplier",amount:-1,operation:"add_multiplied_total",id:"sg:elytra_no_fall",slot:"chest"}]]
