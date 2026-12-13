# ============================================================
# math:combined_score/round
# Macro: {objective:"<objective>"}
# One Horner step: take the smallest score among entities tagged
# math.todo, untag one of them, and set acc = 0.8 * acc + score.
# Recurses until nobody is tagged.
# ============================================================

# #min = smallest remaining score
scoreboard players set #min math.temp 2147483647
$execute as @e[tag=math.todo] run scoreboard players operation #min math.temp < @s $(objective)

# Untag exactly one holder of #min (ties are taken one per round)
$function math:combined_score/take_one {objective:"$(objective)"}

# acc = 0.8 * acc + #min
data modify storage math:temp acc set compute default float {type:"add",inputs:[{type:"mul",inputs:[0.8,{type:"storage",storage:"math:temp",path:"acc"}]},{type:"from_int",input:{type:"score",target:{type:"fixed",name:"#min"},score:"math.temp"}}]}

$execute if entity @e[tag=math.todo,limit=1] run function math:combined_score/round {objective:"$(objective)"}
