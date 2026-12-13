# ============================================================
# Called by: main:vote/check, with a main:game pool entry
# Executor:  Player who clicked a game
# 
# ============================================================

$scoreboard players set @s main.vote $(id)
$tellraw @s ["",{text:"You voted for ",color:"gray"},$(name)]
