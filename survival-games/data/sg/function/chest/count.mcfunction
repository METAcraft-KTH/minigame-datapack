# ============================================================
# sg:chest/count
# Called by: sg:chest/tick
# Executor:  Counting chest marker, at itself
# ============================================================

scoreboard players remove @s sg.timer 1
execute if score @s sg.timer matches ..0 run return run function sg:chest/refill

# update the text once per second
scoreboard players operation #mod sg.temp = @s sg.timer
scoreboard players operation #mod sg.temp %= #20 main.const
execute if score #mod sg.temp matches 0 run function sg:chest/show_time
