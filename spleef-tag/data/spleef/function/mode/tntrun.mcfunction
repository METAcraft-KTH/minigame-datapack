# ============================================================
# spleef:mode/tntrun
# Called by: spleef:state/play/tick every tick in TNT Run
# Executor:  Server
#
# A marker is dropped under every player every 0.2 s. Each one
# crumbles the floor under it 0.3 s later (snow -> air first,
# then clay -> snow, so each block takes two steps).
# ============================================================

# marker age in ticks
scoreboard players add @e[type=marker,tag=spleef.tntrun] spleef.timer 1

execute at @e[type=marker,tag=spleef.tntrun,scores={spleef.timer=10..}] run fill ~-.3 ~-1 ~-.3 ~.3 ~-1 ~.3 air replace snow_block
execute at @e[type=marker,tag=spleef.tntrun,scores={spleef.timer=10..}] run fill ~-.3 ~-1 ~-.3 ~.3 ~-1 ~.3 snow_block replace clay
kill @e[type=marker,tag=spleef.tntrun,scores={spleef.timer=10..}]

scoreboard players operation #mod4 spleef.temp = ?timer spleef.timer
scoreboard players operation #mod4 spleef.temp %= #4 main.const
execute if score #mod4 spleef.temp matches 0 at @a[tag=spleef.alive] run summon marker ~ ~ ~ {Tags:["spleef.tntrun"]}
