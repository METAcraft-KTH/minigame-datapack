# ============================================================
# craft:orders/timed
# Called by: craft:on/gametick, when ?next_order runs out
# Executor:  Server
# ============================================================

execute store result score ?next_order craft.timer run random value 60..100

# ponytail: capped at 12 so the subtitle fits on screen, raise if it still fits
execute store result score #n craft.temp run data get storage craft:data orders
execute if score #n craft.temp matches 12.. run return 0

function craft:orders/add
function craft:hud
