# ============================================================
# Called by: main:superstate/5/announce_winner, print_groups_sum,
#            print_groups_kattis
# Executor:  Server
#
# Input: entities tagged main.rank.todo, each with a main.temp.stat
#
# Prints every one of them to chat, biggest main.temp.stat first.
# Ties share the same place (1, 1, 3, ...). Untags them all.
# ponytail: O(n^2) max-selection, fine for ~100 players.
# ============================================================

scoreboard players set #count main.temp 0
execute if entity @e[tag=main.rank.todo,limit=1] run function main:superstate/5/rank/next
