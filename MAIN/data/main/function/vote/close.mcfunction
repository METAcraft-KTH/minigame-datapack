# ============================================================
# Called by: main:superstate/1/tick (at 200 ticks left),
#            main:superstate/1/go_to_state_2 (fallback)
# Executor:  Server
# 
# Counts the votes, shows the results, and appends the winner
# to main:game display, so it's display[-1] from now on.
# Does nothing if the vote is already closed.
# 
# ============================================================

execute unless score ?vote_open main.state matches 1 run return 0
scoreboard players set ?vote_open main.state 0

# --- COUNT, SHOW AND PICK ---
#   in grid order. games that were already played aren't in the pool, so their call fails.
tellraw @a {text:"\nVote results:",color:"gold",bold:true}
scoreboard players set #best main.temp -1
function main:vote/macro_tally with storage main:game pool[{id:1}]
function main:vote/macro_tally with storage main:game pool[{id:2}]
function main:vote/macro_tally with storage main:game pool[{id:3}]
function main:vote/macro_tally with storage main:game pool[{id:4}]
function main:vote/macro_tally with storage main:game pool[{id:5}]
function main:vote/macro_tally with storage main:game pool[{id:6}]
function main:vote/macro_tally with storage main:game pool[{id:7}]
function main:vote/macro_tally with storage main:game pool[{id:8}]
function main:vote/macro_tally with storage main:game pool[{id:9}]
execute unless entity @a[scores={main.vote=1..}] run tellraw @a {text:" No votes, picking at random",color:"gray"}

execute store result storage main:temp vote.id int 1 run scoreboard players get #best_id main.temp
function main:vote/macro_pick with storage main:temp vote

# --- TAKE THE GRID AWAY ---
clear @a *[custom_data~{main_vote_item:1b}]
execute as @a if items entity @s player.cursor *[custom_data~{main_vote_item:1b}] run item replace entity @s player.cursor with air
execute as @e[type=item] if items entity @s contents *[custom_data~{main_vote_item:1b}] run kill @s
scoreboard players reset * main.vote

tellraw @a ["",{text:"\nNext game: ",color:"gold",bold:true},{storage:"main:game",nbt:"display[-1].name",interpret:true,bold:true},"\n"]
