# ============================================================
# sg:player/landed
# Called by: sg:state/play/tick
# Executor:  Player who just touched the ground after the drop
# ============================================================

clear @s minecraft:elytra
tag @s remove sg.dropping
