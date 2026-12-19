# ============================================================
# spleef:on/gametick
# Called by: main:private/call/gametick
# Executor:  Server
# ============================================================

execute if score ?phase spleef.state matches 0 run function spleef:state/grace/tick
execute if score ?phase spleef.state matches 1 run function spleef:state/play/tick
execute if score ?phase spleef.state matches 2 run function spleef:state/break/tick
