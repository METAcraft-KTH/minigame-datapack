# ============================================================
# Called by: main:api/end_game (once, with storage main:game display[-1])
# Executor:  Server
#
# Converts this game's 💎 (main.points) into ⭐ (main.stars),
# and saves both for good in main.points.<namespace> and
# main.stars.<namespace>.
#
# ============================================================

# everyone online gets a score, so 0 💎 shows as 0 ⭐ and not blank.
# main.stars is set to 0 first, since normalize leaves it alone if nobody scored.
scoreboard players add @a main.points 0
scoreboard players set @a main.stars 0

# the best player gets 1000 ⭐, everyone else ceil(💎 * 1000 / best)
# ponytail: only players online at game end are converted and saved. Anyone offline loses this game's ⭐.
function math:normalize {selector:"@a",objective:"main.points",output:"main.stars",target:1000}

$scoreboard objectives add main.points.$(namespace) dummy
$scoreboard objectives add main.stars.$(namespace) dummy
$execute as @a run scoreboard players operation @s main.points.$(namespace) = @s main.points
$execute as @a run scoreboard players operation @s main.stars.$(namespace) = @s main.stars
