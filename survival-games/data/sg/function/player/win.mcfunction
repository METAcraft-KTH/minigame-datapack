# ============================================================
# sg:player/win
# Called by: sg:state/break/enter
# Executor:  Last player alive
# ============================================================

scoreboard players add @s sg.stats.wins 1
function main:api/give_points {points:40,reason:"Last one standing"}
title @a title ["",{selector:"@s",color:"gold"}]
title @a subtitle {text:"won the round!",color:"yellow"}
tellraw @a ["",{selector:"@s",color:"gold"},{text:" won round ",color:"yellow"},{score:{name:"?round",objective:"sg.state"},color:"yellow"},{text:"!",color:"yellow"}]
