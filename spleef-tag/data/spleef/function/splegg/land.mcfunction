# ============================================================
# spleef:splegg/land
# Called by: spleef:splegg/tick
# Executor:  Egg tracker whose egg just hit something, at itself
# ============================================================

execute store result storage spleef:egg v.x int 1 run scoreboard players get @s spleef.vx
execute store result storage spleef:egg v.y int 1 run scoreboard players get @s spleef.vy
execute store result storage spleef:egg v.z int 1 run scoreboard players get @s spleef.vz
scoreboard players set #ray spleef.temp 25
function spleef:splegg/aim with storage spleef:egg v
kill @s
