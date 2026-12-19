# ============================================================
# craft:shop/deliver
# Called by: craft:shop/submit
# Executor:  Player who delivered an order
# Preconditions: tmp.match holds the order
# ============================================================

item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:-1,add:true}

# Back into the deck so it can be ordered again later
function craft:shop/remove_order with storage craft:data tmp.match

function main:api/give_points with storage craft:data tmp.match
scoreboard players add @s craft.stats.orders 1
tellraw @a ["",{selector:"@s",color:"yellow"},{text:" delivered ",color:"gray"},{nbt:"tmp.match.icon",storage:"craft:data",interpret:true}]
execute at @s run playsound entity.villager.yes master @s ~ ~ ~

function craft:orders/refill
function craft:hud
