# ============================================================
# Called by: main:superstate/1/go_to_state_2 (once)
# Executor:  Server
# 
# Runs ONCE, at the start of superstate 2.
# Puts players who never picked a group in Others, then
# locks in the group of every online player.
# 
# ============================================================

# players who never picked go to Others, through pick so they get the message too
execute as @a[tag=!admin] unless score @s main.team matches 1..5 run scoreboard players set @s main.team_pick 5
execute as @a[scores={main.team_pick=5}] run function main:team/pick

# lock everyone in and take the selector away
tag @a add main.team_locked
scoreboard players reset * main.team_pick
dialog clear @a
clear @a carrot_on_a_stick[custom_data~{main_team_selector:1b}]
