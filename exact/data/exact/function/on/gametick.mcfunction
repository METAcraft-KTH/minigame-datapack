# ============================================================
# exact:on/gametick
# Called by: main:private/call/gametick
# Executor:  Server
#
# Runs every tick while the game is running (superstate 3).
# Main dispatcher for phase logic.
# ============================================================

# Nobody takes damage: several tasks involve hitting or getting hit, and the
# advancements still fire with the damage fully resisted. The 5 second duration
# is refreshed every tick, so it lapses by itself if the game is force-ended.
# Task 30 (kill someone) is the exception, but only while its task phase runs.
execute unless score ?task exact.state matches 30 run effect give @a[tag=!admin] minecraft:resistance 5 4 true
execute unless score ?phase exact.state matches 1 run effect give @a[tag=!admin] minecraft:resistance 5 4 true
effect give @a[tag=!admin] minecraft:saturation 5 0 true

# Increment phase timer
scoreboard players add ?phase_timer exact.timer 1

# Dispatch to phase-specific tick functions
execute if score ?phase exact.state matches 0 run function exact:state/pregame/tick
execute if score ?phase exact.state matches 1 run function exact:state/ingame_task/tick
execute if score ?phase exact.state matches 2 run function exact:state/ingame_wait/tick
