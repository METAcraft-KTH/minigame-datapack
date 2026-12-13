# ============================================================
# Called by: main:vote/tick
# Executor:  Player whose grid is missing items
# Preconditions: @s main.temp = how many grid items are left in the inventory
# 
# A game slot without a grid item means that game was clicked,
# however it left (click, shift-click, number key, F or Q).
# "Without a grid item" rather than "empty", so a number-key
# swap with the group selector counts too.
# 
# The slots MUST match "slot" in main:game all (see _load).
# A game that's not in the pool anymore (already played) makes
# the macro call fail, so clicking its pane isn't a vote.
# 
# ============================================================

# 1..: only if there is a grid at all. an empty one (new player, vote just opened)
#   is only drawn, it isn't a vote for all 9 games.
execute if score @s main.temp matches 1.. unless items entity @s inventory.3 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:1}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.4 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:2}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.5 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:3}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.12 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:4}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.13 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:5}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.14 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:6}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.21 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:7}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.22 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:8}]
execute if score @s main.temp matches 1.. unless items entity @s inventory.23 *[custom_data~{main_vote_item:1b}] run function main:vote/macro_cast with storage main:game pool[{id:9}]

# put everything back, in the color of the (new) vote
function main:vote/render
