# ============================================================
# Called by: main:vote/check
# Executor:  Player to draw the vote grid for
# 
# Draws the whole 27-slot grid: glass panes in the color of
# the player's vote (black if none), and the games still in
# the pool on top, in their "slot".
# 
# ============================================================

# take back stray grid items (hotbar, offhand, cursor)
clear @s *[custom_data~{main_vote_item:1b}]
execute if items entity @s player.cursor *[custom_data~{main_vote_item:1b}] run item replace entity @s player.cursor with air

# pane color
data modify storage main:temp vote.pane set value "black"
execute store result storage main:temp vote.id int 1 run scoreboard players get @s main.vote
execute if score @s main.vote matches 1.. run function main:vote/macro_get_pane with storage main:temp vote
function main:vote/macro_fill_panes with storage main:temp vote

# ⭐ multiplier of this round, for the tooltips
function main:util/get_multiplier

# games. played ones aren't in the pool, so the macro call fails and their slot keeps its pane.
function main:vote/macro_draw_game with storage main:game pool[{id:1}]
function main:vote/macro_draw_game with storage main:game pool[{id:2}]
function main:vote/macro_draw_game with storage main:game pool[{id:3}]
function main:vote/macro_draw_game with storage main:game pool[{id:4}]
function main:vote/macro_draw_game with storage main:game pool[{id:5}]
function main:vote/macro_draw_game with storage main:game pool[{id:6}]
function main:vote/macro_draw_game with storage main:game pool[{id:7}]
function main:vote/macro_draw_game with storage main:game pool[{id:8}]
function main:vote/macro_draw_game with storage main:game pool[{id:9}]

# locked games (not in main:game all, see _load). clicking one fails macro_cast in main:vote/check, so it's no vote.
item replace entity @s inventory.4 with minecraft:barrier[item_name={text:"???",color:"dark_gray"},lore=[{text:"This game may become playable in a future Super Hexathlon...",color:"gray",italic:true}],custom_data={main_vote_item:1b}]
item replace entity @s inventory.14 with minecraft:barrier[item_name={text:"???",color:"dark_gray"},lore=[{text:"This game may become playable in a future Super Hexathlon...",color:"gray",italic:true}],custom_data={main_vote_item:1b}]
