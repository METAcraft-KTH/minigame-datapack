## PREGAME: Players have just TPed from the lobby to the arena. Maybe run a cutscene and/or display game instructions

# increment timer
scoreboard players add ?timer qq.game 1
# calculate remaining time (MAIN number providers, rounded up)
scoreboard players operation #ticks main.temp = time.pregame qq.config
scoreboard players operation #ticks main.temp -= ?timer qq.game
execute store result score #min qq.temp run compute default integer main:time/min
execute store result score #sec_tens qq.temp run compute default integer main:time/sec_tens
execute store result score #sec_ones qq.temp run compute default integer main:time/sec_ones
# display remaining time
execute run bossbar set qq:timer name ["Intro ",{"score":{"name":"#min","objective":"qq.temp"}},":",{"score":{"name":"#sec_tens","objective":"qq.temp"}},{"score":{"name":"#sec_ones","objective":"qq.temp"}}]
execute store result bossbar qq:timer value run scoreboard players get ?timer qq.game

## start game (for real)
execute if score ?timer qq.game >= time.pregame qq.config run function qq:states/ingame/start

# disallow offhand
execute as @a[tag=!admin] if items entity @s weapon.offhand * at @s run function qq:states/ingame/no_offhand

# Disallow dropping items
execute as @e[type=item] at @s on origin if entity @s[tag=!admin] run tag @n[type=item] add qq.pickup
execute as @e[type=item,tag=qq.pickup] at @s on origin run data modify entity @n[type=item] Owner set from entity @s UUID
execute as @e[type=item,tag=qq.pickup] run data modify entity @s PickupDelay set value 0s
execute as @e[type=item,tag=qq.pickup] at @s on origin run tp @n[type=item] @s