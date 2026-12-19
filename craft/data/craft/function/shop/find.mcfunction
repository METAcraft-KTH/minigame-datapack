# ============================================================
# craft:shop/find
# Called by: craft:shop/submit, itself
# Executor:  Player who right-clicked the villager
#
# Walks tmp.check (a copy of the orders). Returns 1 with the
# matching order in tmp.match if the mainhand item is ordered.
# ============================================================

execute unless data storage craft:data tmp.check[0] run return fail
data modify storage craft:data tmp.match set from storage craft:data tmp.check[0]
data remove storage craft:data tmp.check[0]

scoreboard players set #hit craft.temp 0
function craft:shop/matches with storage craft:data tmp.match
execute if score #hit craft.temp matches 1 run return 1

return run function craft:shop/find
