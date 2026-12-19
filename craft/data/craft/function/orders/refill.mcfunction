# ============================================================
# craft:orders/refill
# Called by: craft:on/gamestart, craft:shop/deliver, itself
# Executor:  Server
#
# Adds orders until there are at least 5.
# ============================================================

execute store result score #n craft.temp run data get storage craft:data orders
execute if score #n craft.temp matches ..4 run function craft:orders/add
execute if score #n craft.temp matches ..3 run function craft:orders/refill
