# ============================================================
# math:normalize
# Macro: {selector:"<selector>", objective:"<objective>", output:"<objective>", target:<int>}
#   e.g. function math:normalize {selector:"@a",objective:"tf.stats.kills",output:"main.points",target:1000}
#
# Scales every score so the best one becomes exactly `target`:
#   output = ceil(score * target / max)
# e.g. target 1000, max 2340: 2340 -> 1000, 2159 -> 923, 1849 -> 791
#
# Exact integer math, no floats: ceil(a/m) = floor((a + m - 1) / m) for m > 0,
# and scoreboard /= rounds down. Correct for negative scores too.
# ponytail: overflows if score * target > 2147483647 (~2.1M points at target 1000).
#
# Entities without a score in `objective` are skipped (output untouched).
# Returns 0 and changes nothing if the best score is 0 or less.
# `output` may equal `objective` to normalize in place.
# ============================================================

$execute as $(selector) if score @s $(objective) matches -2147483648.. run tag @s add math.norm

# #max = best score
scoreboard players set #max math.temp -2147483648
$scoreboard players operation #max math.temp > @e[tag=math.norm] $(objective)
execute unless score #max math.temp matches 1.. run tag @e[tag=math.norm] remove math.norm
execute unless score #max math.temp matches 1.. run return 0

# output = (score * target + max - 1) / max
$scoreboard players set #target math.temp $(target)
$execute as @e[tag=math.norm] run scoreboard players operation @s $(output) = @s $(objective)
$scoreboard players operation @e[tag=math.norm] $(output) *= #target math.temp
$scoreboard players operation @e[tag=math.norm] $(output) += #max math.temp
$scoreboard players remove @e[tag=math.norm] $(output) 1
$scoreboard players operation @e[tag=math.norm] $(output) /= #max math.temp

tag @e[tag=math.norm] remove math.norm
return 1
