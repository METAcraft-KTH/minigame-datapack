# ============================================================
# sg:on/gametick
# Called by: main:private/call/gametick
# Executor:  Server
#
# Runs every tick while the game is running.
# ============================================================

execute if score ?phase sg.state matches 0 run function sg:state/prep/tick
execute if score ?phase sg.state matches 1 run function sg:state/play/tick
execute if score ?phase sg.state matches 2 run function sg:state/break/tick

function sg:chest/tick
