# ============================================================
# Called by: main:superstate/0/go_to_state_1, main:superstate/4/go_to_state_1
# Executor:  Server
# 
# Opens the vote for the next game. main:vote/tick draws
# everyone's vote grid on the next tick.
# 
# ============================================================

scoreboard players set ?vote_open main.state 1
tellraw @a ["",{text:"\nVote for the next game! ",color:"gold",bold:true},{text:"Open your inventory (",color:"white"},{keybind:"key.inventory",color:"white"},{text:") and click a game.\n",color:"white"}]
