## INGAME PHASE: The game has begun, and people are playing

# increment timer
scoreboard players add ?timer qq.game 1
# calculate remaining time (MAIN number providers, rounded up)
scoreboard players operation #ticks main.temp = time.ingame qq.config
scoreboard players operation #ticks main.temp -= ?timer qq.game
execute store result score #min qq.temp run compute default integer main:time/min
execute store result score #sec_tens qq.temp run compute default integer main:time/sec_tens
execute store result score #sec_ones qq.temp run compute default integer main:time/sec_ones
# display remaining time
# One in the Quiver
execute if score mode qq.config matches 0 run bossbar set qq:timer name ["One in the Quiver ends in ",{"score":{"name":"#min","objective":"qq.temp"}},":",{"score":{"name":"#sec_tens","objective":"qq.temp"}},{"score":{"name":"#sec_ones","objective":"qq.temp"}}]

# Ray Tag
execute if score mode qq.config matches 1 run bossbar set qq:timer name ["Ray Tag ends in ",{"score":{"name":"#min","objective":"qq.temp"}},":",{"score":{"name":"#sec_tens","objective":"qq.temp"}},{"score":{"name":"#sec_ones","objective":"qq.temp"}}]

# Quake Mode
execute if score mode qq.config matches 2 run bossbar set qq:timer name ["Quake Mode ends in ",{"score":{"name":"#min","objective":"qq.temp"}},":",{"score":{"name":"#sec_tens","objective":"qq.temp"}},{"score":{"name":"#sec_ones","objective":"qq.temp"}}]

# Ghost Trick
execute if score mode qq.config matches 3 run bossbar set qq:timer name ["Trident Trick ends in ",{"score":{"name":"#min","objective":"qq.temp"}},":",{"score":{"name":"#sec_tens","objective":"qq.temp"}},{"score":{"name":"#sec_ones","objective":"qq.temp"}}]


execute store result bossbar qq:timer value run scoreboard players get ?timer qq.game

## end game
execute if score ?timer qq.game >= time.ingame qq.config run function qq:states/postgame/start

# spawn timer
execute as @a[tag=!admin] if score @s qq.time_alive matches ..60 at @s run function qq:states/ingame/spawn_timer

# disallow offhand
execute as @a[tag=!admin] if items entity @s weapon.offhand * at @s run function qq:states/ingame/no_offhand

# Disallow dropping items
execute as @e[type=item] at @s on origin if entity @s[tag=!admin] run tag @n[type=item] add qq.pickup
execute as @e[type=item,tag=qq.pickup] at @s on origin run data modify entity @n[type=item] Owner set from entity @s UUID
execute as @e[type=item,tag=qq.pickup] run data modify entity @s PickupDelay set value 0s
execute as @e[type=item,tag=qq.pickup] at @s on origin run tp @n[type=item] @s


# ghost trick tick
execute if score mode qq.config matches 3 run function qq:states/ingame/ghost_trick_tick