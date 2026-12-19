# ============================================================
# craft:orders/add
# Called by: craft:orders/timed, craft:orders/refill
# Executor:  Server
#
# Moves a random item from `available` to `orders`, so the same
# item is never ordered twice at once.
# ============================================================

execute store result score #len craft.temp run data get storage craft:data available
execute store result score #i craft.temp run random value 0..9999
scoreboard players operation #i craft.temp %= #len craft.temp
execute store result storage craft:data tmp.i int 1 run scoreboard players get #i craft.temp
function craft:orders/add_at with storage craft:data tmp
