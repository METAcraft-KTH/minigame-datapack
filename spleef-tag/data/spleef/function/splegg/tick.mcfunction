# ============================================================
# spleef:splegg/tick
# Called by: spleef:state/play/tick
# Executor:  Egg tracker (item_display), at itself
# ============================================================

# landed: the tracker sits where the egg was a tick before it hit
# (0.25 above it, at the snowball's passenger seat), so raycast
# along the egg's last velocity to the block it hit
execute unless predicate {type:"entity_properties",entity:"this",predicate:{vehicle:{}}} run return run function spleef:splegg/land

# still flying: remember the egg's velocity (x1000). Not its Rotation:
# projectiles store a mirrored, lagging rotation, so rays aimed by it miss.
execute store result score @s spleef.vx on vehicle run data get entity @s Motion[0] 1000
execute store result score @s spleef.vy on vehicle run data get entity @s Motion[1] 1000
execute store result score @s spleef.vz on vehicle run data get entity @s Motion[2] 1000
