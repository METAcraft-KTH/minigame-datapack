# ============================================================
# Called by: The player to receive 💎s.
#
# Macro args: {points:5,reason:"Survived round"}
# 
# Adds 💎s to main.points, the ongoing game's total,
# and optionally a reason for why it is granted.
# 
# ============================================================

$scoreboard players add @s main.points $(points)
$tellraw @s ["",{text:"[",color:"gray"},{text:"+$(points)",color:"aqua","bold":true},"💎",{text:" $(reason)]",color:"gray"}]
execute at @s run playsound block.amethyst_block.resonate master @s ~ ~ ~