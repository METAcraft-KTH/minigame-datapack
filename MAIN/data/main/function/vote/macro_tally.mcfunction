# ============================================================
# Called by: main:vote/close, with a main:game pool entry
# Executor:  Server
# 
# Shows this game's votes (no row if it has none), and keeps it as #best_id if it
# beats the best so far. Each game scores votes*100 + 0..99,
# so the most votes wins, ties are broken at random, and no
# votes at all gives a random game.
# 
# ============================================================

$execute store result score #votes main.temp if entity @a[scores={main.vote=$(id)}]
$execute if score #votes main.temp matches 1.. run tellraw @a ["",{text:" "},$(name),{text:": ",color:"gray"},{score:{name:"#votes",objective:"main.temp"}}]

scoreboard players operation #votes main.temp *= #100 main.const
execute store result score #rand main.temp run random value 0..99
scoreboard players operation #votes main.temp += #rand main.temp
$execute if score #votes main.temp > #best main.temp run scoreboard players set #best_id main.temp $(id)
execute if score #votes main.temp > #best main.temp run scoreboard players operation #best main.temp = #votes main.temp
