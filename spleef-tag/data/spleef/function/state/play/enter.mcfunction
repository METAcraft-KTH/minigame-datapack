# ============================================================
# spleef:state/play/enter
# Called by: spleef:state/grace/tick when the grace period ends
# Executor:  Server
# ============================================================

scoreboard players set ?phase spleef.state 1
scoreboard players set ?timer spleef.timer 0
execute store result score ?start_count spleef.state if entity @a[tag=spleef.alive]

# ?mode 0 = no mode yet, so the first roll can be any of the 4
scoreboard players set ?mode spleef.state 0
function spleef:mode/switch
