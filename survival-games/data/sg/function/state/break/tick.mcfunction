# ============================================================
# sg:state/break/tick
# Called by: sg:on/gametick
# Executor:  Server
# ============================================================

scoreboard players add ?phase_timer sg.timer 1

execute unless score ?phase_timer sg.timer >= #break_ticks sg.state run return 0
execute if score ?round sg.state >= #rounds sg.state run return run function sg:end
function sg:state/prep/enter
