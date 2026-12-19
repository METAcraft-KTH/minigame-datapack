# ============================================================
# craft:on/gamestart
# Called by: main:private/call/gamestart (once)
# Executor:  Server
# ============================================================

scoreboard players set ?time_left craft.timer 12000
scoreboard players set ?next_order craft.timer 80
scoreboard players set @a craft.stats.orders 0

# Fresh deck: every pool item is available, no active orders
data modify storage craft:data orders set value []
data modify storage craft:data available set from storage craft:data pool

gamerule fall_damage true
gamerule natural_health_regeneration true
gamemode survival @a[tag=!admin]
spawnpoint @a[tag=!admin] 60000 100 60004

bossbar set craft:timer visible true

function craft:orders/refill
function craft:second
