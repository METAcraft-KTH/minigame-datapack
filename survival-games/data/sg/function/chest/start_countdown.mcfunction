# ============================================================
# sg:chest/start_countdown
# Called by: sg:chest/tick
# Executor:  Chest marker, at itself
# ============================================================

tag @s add sg.chest.counting
# 3 minutes
scoreboard players set @s sg.timer 3600
function sg:chest/show_time
