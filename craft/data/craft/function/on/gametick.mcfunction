# ============================================================
# craft:on/gametick
# Called by: main:private/call/gametick
# Executor:  Server
# ============================================================

scoreboard players remove ?time_left craft.timer 1
execute if score ?time_left craft.timer matches ..0 run return run function craft:end

# New order every 3-5 seconds
scoreboard players remove ?next_order craft.timer 1
execute if score ?next_order craft.timer matches ..0 run function craft:orders/timed

# Villager clicks
execute as @e[type=minecraft:interaction,tag=craft.shop] if data entity @s interaction run function craft:shop/clicked

# HUD once per second
scoreboard players operation #sec craft.temp = ?time_left craft.timer
scoreboard players operation #sec craft.temp %= #20 main.const
execute if score #sec craft.temp matches 0 run function craft:second
