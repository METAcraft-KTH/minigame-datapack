# ============================================================
# sg:chest/start_countdown
# Called by: sg:chest/tick
# Executor:  Chest marker, at itself
# ============================================================

tag @s add sg.chest.counting
# 5 minutes
scoreboard players set @s sg.timer 6000
function sg:chest/show_time
