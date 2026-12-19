summon item ~ ~ ~ {Item:{id:"minecraft:stone", count:1},Tags:["set_item"],PickupDelay:0}
data modify entity @n[type=item,tag=set_item,distance=0] Owner set from entity @s UUID
item replace entity @n[type=item,tag=set_item,distance=0] contents from entity @s weapon.offhand
item replace entity @s weapon.offhand with air
