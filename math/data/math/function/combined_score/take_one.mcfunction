# ============================================================
# math:combined_score/take_one
# Macro: {objective:"<objective>"}
# Untags the first math.todo entity whose score equals #min.
# return run stops after the first match, so only one is untagged.
# ============================================================

$execute as @e[tag=math.todo] if score @s $(objective) = #min math.temp run return run tag @s remove math.todo
