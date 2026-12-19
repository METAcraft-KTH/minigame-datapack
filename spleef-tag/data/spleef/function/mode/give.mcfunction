# ============================================================
# spleef:mode/give
# Called by: spleef:mode/switch, spleef:on/player/rejoin
# Executor:  Alive player
#
# Swaps the player's mode items for the current mode's.
# Wind charges are kept.
# ============================================================

clear @s golden_shovel
clear @s bow
clear @s arrow
clear @s snowball

# ponytail: efficiency 5 so clay breaks instantly (a bare gold shovel takes 2 ticks)
execute if score ?mode spleef.state matches 1 run give @s golden_shovel[unbreakable={},enchantments={efficiency:5},can_break={blocks:"#spleef:breakable"},tooltip_display={hidden_components:["unbreakable","enchantments","can_break"]}]
execute if score ?mode spleef.state matches 2 run give @s bow[unbreakable={},enchantments={infinity:1,punch:1},tooltip_display={hidden_components:["unbreakable"]}]
execute if score ?mode spleef.state matches 2 run give @s arrow
execute if score ?mode spleef.state matches 4 run give @s snowball[item_model="minecraft:egg",item_name="Splegg"] 16
