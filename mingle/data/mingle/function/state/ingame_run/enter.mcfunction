# ============================================================
# mingle:state/ingame_run/enter
# Called by: mingle:state/pregame/tick, mingle:state/ingame_wait/tick
# Executor:  Server
#
# Starts a 30-second mingle round and rolls target group size.
# ============================================================

scoreboard players set ?phase mingle.state 1
scoreboard players set ?phase_timer mingle.timer 0
scoreboard players add ?round mingle.state 1
execute store result score ?target_group mingle.state run random value 2..6

tag @a remove mingle.in_cp
tag @a remove mingle.player.correct
tag @a remove mingle.winner
tag @a remove mingle.loser

# enable 4-15 random control points
execute store result storage mingle:tmp n int 1 run random value 4..15
function mingle:cp/enable_random with storage mingle:tmp

# revive dead (and rejoined spectating) players at the map center, full health
tp @a[tag=!admin,gamemode=spectator] 70000 100 60000
tag @a remove mingle.dead
gamemode adventure @a[tag=!admin]
# ponytail: natural regen is off in the baseline, so heal once per round instead
effect give @a[tag=!admin] minecraft:instant_health 1 4 true

effect give @a[tag=!admin] speed 2 1 true

# give wools
execute as @a[tag=!admin] run function mingle:state/ingame_run/get_wool