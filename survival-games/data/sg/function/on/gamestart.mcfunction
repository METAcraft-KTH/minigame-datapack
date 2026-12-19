# ============================================================
# sg:on/gamestart
# Called by: main:private/call/gamestart (once)
# Executor:  Server
#
# Runs ONCE: on the tick when superstate changes to 3.
# Players are already at player_starting_coords (inside the box).
# ============================================================

# gamerules that differ from MAIN's baseline
gamerule keep_inventory false
gamerule natural_health_regeneration true
gamerule fall_damage true

scoreboard players set ?round sg.state 0

# everyone present gets a score, so the outro lists them
scoreboard players reset * sg.stats.kills
scoreboard players reset * sg.stats.wins
scoreboard players set @a[tag=!admin] sg.stats.kills 0
scoreboard players set @a[tag=!admin] sg.stats.wins 0

function sg:state/prep/enter
