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

# the best player gets the round's target ⭐ (1000 in game 1 up to 2000 in games 6 and 7, see main:util/get_multiplier),
# everyone else ceil(💎 * target / best)
# ponytail: only players online at game end are converted and saved. Anyone offline loses this game's ⭐.
function main:util/get_multiplier
data modify storage main:temp normalize set value {selector:"@a",objective:"main.points",output:"main.stars"}
data modify storage main:temp normalize.target set from storage main:temp multiplier.target
function math:normalize with storage main:temp normalize

$scoreboard objectives add main.points.$(namespace) dummy
$scoreboard objectives add main.stars.$(namespace) dummy
# sidebar title for admin:stats/game
$scoreboard objectives modify main.stars.$(namespace) displayname "⭐ $(gamename)"
$execute as @a run scoreboard players operation @s main.points.$(namespace) = @s main.points
$execute as @a run scoreboard players operation @s main.stars.$(namespace) = @s main.stars
execute as @a run scoreboard players operation @s main.stars.total += @s main.stars
