## POSTGAME: The game has ended, and players will be teleported back soon.

# increment timer
scoreboard players add ?timer qq.game 1
# calculate remaining time (MAIN number providers, rounded up)
scoreboard players operation #ticks main.temp = time.postgame qq.config
scoreboard players operation #ticks main.temp -= ?timer qq.game
execute store result score #min qq.temp run compute default integer main:time/min
execute store result score #sec_tens qq.temp run compute default integer main:time/sec_tens
execute store result score #sec_ones qq.temp run compute default integer main:time/sec_ones
# display remaining time
# if not last mode
execute unless score mode qq.config matches 3 run bossbar set qq:timer name ["Travelling to next mode in ",{"score":{"name":"#min","objective":"qq.temp"}},":",{"score":{"name":"#sec_tens","objective":"qq.temp"}},{"score":{"name":"#sec_ones","objective":"qq.temp"}}]

# if last mode
execute if score mode qq.config matches 3 run bossbar set qq:timer name ["Returning to lobby in ",{"score":{"name":"#min","objective":"qq.temp"}},":",{"score":{"name":"#sec_tens","objective":"qq.temp"}},{"score":{"name":"#sec_ones","objective":"qq.temp"}}]

execute store result bossbar qq:timer value run scoreboard players get ?timer qq.game

## next mode or return to lobby
execute if score ?timer qq.game >= time.postgame qq.config run function qq:states/postgame/next_mode