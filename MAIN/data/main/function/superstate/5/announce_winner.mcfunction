# ============================================================
# Called by: main:superstate/4/go_to_state_5 (scheduled, 2s later)
# Executor:  Server
#
# Declares the player with the most total ⭐, and prints the full
# player leaderboard. The group leaderboards follow 10s apart:
#   players -> main:superstate/5/print_groups_sum -> print_groups_kattis
# Players are already in the lobby (main:superstate/4/tick), so they
# can just run around while the lists come in.
# ============================================================

# --- TITLE THE WINNER(S) ---
scoreboard players set #max main.temp -2147483648
scoreboard players operation #max main.temp > @a main.stars.total
execute as @a if score @s main.stars.total = #max main.temp run tag @s add main.winner
title @a times 10 120 20
title @a subtitle ""
title @a title [{selector:"@a[tag=main.winner]",color:"gold",bold:true},{text:" WINS",color:"white",bold:true}]
tag @a remove main.winner

execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1

# --- FULL PLAYER LEADERBOARD ---
scoreboard players reset * main.temp.stat
execute as @a if score @s main.stars.total matches -2147483648.. run scoreboard players operation @s main.temp.stat = @s main.stars.total
tag @a[scores={main.temp.stat=-2147483648..}] add main.rank.todo
tellraw @a {text:"——————————————————————————————",color:"#E83D84",strikethrough:true}
tellraw @a {text:"Final standings: players",color:"yellow",bold:true}
tellraw @a ""
function main:superstate/5/rank/start
tellraw @a {text:"——————————————————————————————",color:"#E83D84",strikethrough:true}

schedule function main:superstate/5/print_groups_sum 10s replace
