# ============================================================
# Called by: main:superstate/1/macro_summon_camera
# Executor:  The newly summoned camera entity
# ============================================================

data merge entity @s {Tags:["main.camera"],teleport_duration:12}
$tp @s $(camera_coords)
