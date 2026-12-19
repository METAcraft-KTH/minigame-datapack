# ============================================================
# sg:state/play/tick
# Called by: sg:on/gametick
# Executor:  Server
# ============================================================

scoreboard players add ?phase_timer sg.timer 1

# take the elytra away on landing. Not in the first 2 s: clients still
# standing on the just-removed glass report being on the ground.
execute if score ?phase_timer sg.timer matches 40.. as @a[tag=sg.dropping] if predicate sg:on_ground run function sg:player/landed

# end of round: one left (or none, for solo tests), or time's up
execute store result score #alive sg.temp if entity @a[tag=sg.alive]
execute if score #alive sg.temp matches ..1 if score ?start_count sg.state matches 2.. run return run function sg:state/break/enter
execute if score #alive sg.temp matches 0 run return run function sg:state/break/enter
execute if score ?phase_timer sg.timer >= #play_ticks sg.state run return run function sg:state/break/enter

# glow everyone still alive (sg:state/break/enter clears it)
execute if score ?phase_timer sg.timer = #glow_ticks sg.state run function sg:state/play/glow

# HUD, twice a second
scoreboard players operation #mod sg.temp = ?phase_timer sg.timer
scoreboard players operation #mod sg.temp %= #10 main.const
execute if score #mod sg.temp matches 0 run function sg:state/play/hud
