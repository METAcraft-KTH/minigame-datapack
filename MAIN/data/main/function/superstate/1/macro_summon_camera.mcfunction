# ============================================================
# Called by: main:superstate/1/macro_get_intro (once)
# Executor:  Server
# 
# Receives the coords for the camera entity,
# and summons it.
# 
# ============================================================

kill @e[tag=main.camera,type=block_display]
$tp @a $(camera_coords)
# rotate via @s: selectors can't find the entity while its chunk is still loading
$execute at @p summon block_display run function main:superstate/1/setup_camera {camera_coords:"$(camera_coords)"}
#execute as @a at @s run spectate @n[tag=main.camera]