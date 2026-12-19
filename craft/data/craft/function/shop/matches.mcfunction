# ============================================================
# craft:shop/matches
# Called by: craft:shop/find
# Executor:  Player who right-clicked the villager
# Macro args: an order ({id, ...})
# ============================================================

$execute if items entity @s weapon.mainhand $(id) run scoreboard players set #hit craft.temp 1
