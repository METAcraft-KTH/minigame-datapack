# ============================================================
# math:combined_score
# Macro: {selector:"<selector>", objective:"<objective>"}
#   e.g. function math:combined_score {selector:"@a[team=group.red]",objective:"tf.stats.kills"}
#
# Kattis-style combined score of a group:
#   S = 1/f * sum_{i=0}^{n-1} (1 - 1/f)^i * s_i,  s_0 >= s_1 >= ... >= s_{n-1}
# with f = 5, i.e. S = 0.2 * sum 0.8^i * s_i.
#
# Output: storage math:io output - S as a float
# Return: floor(S)
# Entities without a score in the objective are skipped
# (same result as a score of 0, which adds nothing).
#
# Evaluated with Horner's rule, smallest score first:
#   acc = 0; repeat n times: acc = 0.8 * acc + (smallest remaining score)
#   S = acc / 5
# ponytail: O(n^2) selection of the smallest; fine below ~100 entities
# (maxCommandChainLength 65536). Upgrade to a real sort if groups get bigger.
# ponytail: f fixed at 5 (Kattis). Change the 0.8 and 5 to use another f.
# ============================================================

$tag $(selector) add math.todo
$execute as @e[tag=math.todo] unless score @s $(objective) matches -2147483648.. run tag @s remove math.todo

data modify storage math:temp acc set value 0.0d
$execute if entity @e[tag=math.todo,limit=1] run function math:combined_score/round {objective:"$(objective)"}

data modify storage math:io output set compute default float {type:"div",left:{type:"storage",storage:"math:temp",path:"acc"},right:5}
return run compute default float {type:"storage",storage:"math:io",path:"output"}
