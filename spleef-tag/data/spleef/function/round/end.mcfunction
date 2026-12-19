# ============================================================
# spleef:round/end
# Called by: spleef:state/play/tick when 1 (or 0) players remain
# Executor:  Server
#
# Ends the round. After round 3 the game ends, otherwise a
# 5 second break leads into the next round.
# ============================================================

execute as @a[tag=spleef.alive] run tellraw @a ["",{text:"🏆 ",color:"gold"},{selector:"@s",color:"gold"},{text:" is the last one standing!",color:"yellow"}]
execute as @a[tag=spleef.alive] run function main:api/give_points {points:50,reason:"Last one standing"}

# cleanup
kill @e[type=marker,tag=spleef.tntrun]
kill @e[type=item_display,tag=spleef.egg_tracker]
execute positioned 30021 20 50021 run kill @e[type=snowball,distance=..300]
execute positioned 30021 20 50021 run kill @e[type=arrow,distance=..300]
tag @a remove spleef.alive

# last round: hand control back to MAIN
execute if score ?round spleef.state matches 3.. run effect clear @a[tag=!admin]
execute if score ?round spleef.state matches 3.. run return run function main:api/end_game

scoreboard players set ?phase spleef.state 2
scoreboard players set ?timer spleef.timer 100
