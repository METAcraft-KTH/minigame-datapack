# Increment phase timer
scoreboard players add ?phase_timer tnttag.timer 1

# Dispatch to phase-specific tick functions
execute if score ?phase tnttag.state matches 0 run function tnttag:state/pregame/tick
execute if score ?phase tnttag.state matches 1 run function tnttag:state/ingame_tag/tick

# respawn dead players after 10 seconds (blindness is re-applied every tick,
# because the respawn itself can clear effects given in on/player/death)
spawnpoint @a 10000 100 60000
effect give @a[scores={tnttag.respawn=1..}] blindness 2 0 true
scoreboard players remove @a[scores={tnttag.respawn=1..}] tnttag.respawn 1
execute as @a[scores={tnttag.respawn=0}] run function tnttag:respawn

# movement tracking, once per second: moved = moved * 4/5 + distance walked/sprinted this second
scoreboard players operation #sec tnttag.temp = ?phase_timer tnttag.timer
scoreboard players operation #sec tnttag.temp %= #20 main.const
execute if score #sec tnttag.temp matches 0 run function tnttag:update_moved


clear @a[tag=!admin,team=!tnttag.has_tnt] tnt
clear @a[tag=!admin,team=!tnttag.has_diamond] diamond_block
clear @a[tag=!admin,team=] player_head

execute as @a[tag=!admin,team=tnttag.has_tnt] run item replace entity @s armor.head with tnt[enchantments={binding_curse:1},item_model="tnt"]
execute as @a[tag=!admin,team=tnttag.has_tnt] unless predicate {type:"entity_properties",entity:"this",predicate:{"minecraft:equipment":{mainhand:{items:"tnt"}}}} run clear @s tnt
execute as @a[tag=!admin,team=tnttag.has_tnt] run item replace entity @s weapon.mainhand with tnt[item_name={text:"Punch someone to give me away!",color:"red"}]

execute as @a[tag=!admin,team=tnttag.has_diamond] run item replace entity @s armor.head with diamond_block[enchantments={binding_curse:1},item_model="diamond_block"]
execute as @a[tag=!admin,team=tnttag.has_diamond] unless predicate {type:"entity_properties",entity:"this",predicate:{"minecraft:equipment":{mainhand:{items:"diamond_block"}}}} run clear @s diamond_block
execute as @a[tag=!admin,team=tnttag.has_diamond] run item replace entity @s weapon.mainhand with diamond_block[item_name={text:"Don't let other players take me away!",color:"aqua"}]

effect give @a regeneration 3 1 true
effect give @a saturation 3 2 true

effect give @a speed 3 1 true
effect give @a[team=tnttag.has_tnt] speed 3 3 true
effect give @a[team=tnttag.has_tnt] jump_boost 3 1
effect clear @a[team=tnttag.has_tnt] glowing
effect give @a[team=tnttag.has_diamond] slowness 3 0
effect give @a[team=tnttag.has_diamond] glowing 1 0

execute at @a[team=tnttag.has_tnt] if predicate {type:"random_chance",chance:0.3} run particle lava ~ ~1.6 ~ 0 0 0 0.1 1 normal
execute at @a[team=tnttag.has_diamond] run particle wax_off ~ ~1 ~ .3 .3 .3 0.4 1 normal

execute at @a run kill @e[type=item,distance=..4,nbt={Item:{id:"minecraft:tnt"}}]
execute at @a run kill @e[type=item,distance=..4,nbt={Item:{id:"minecraft:diamond_block"}}]
