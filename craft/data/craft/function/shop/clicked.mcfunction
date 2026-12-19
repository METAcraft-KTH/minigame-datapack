# ============================================================
# craft:shop/clicked
# Called by: craft:on/gametick
# Executor:  The shop interaction entity, after a right-click
# ============================================================

execute on target run function craft:shop/submit
data remove entity @s interaction
