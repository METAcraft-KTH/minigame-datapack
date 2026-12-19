# ============================================================
# Called by: main:superstate/4/tick (once, on superstate end)
# Executor:  Server
# 
# Runs when we're going back to lobby (and no more games are left)
# 
# ============================================================

# reapply the title with a different timing, since the lagspike is over
title @a times 0 20 20
title @a title {"text":"ABA","font":"hexathlon:font","shadow_color":0}

setworldspawn 0 64 50000
scoreboard objectives setdisplay sidebar main.stars.total
# players run around in the lobby while the final standings come in
gamerule fall_damage false

# --- DECLARE THE WINNER AND PRINT THE FINAL STANDINGS ---
#   after the screen wipe above has cleared, so it doesn't get overwritten
schedule function main:superstate/5/announce_winner 40t replace

# --- BEGIN SUPERSTATE 5 ---
scoreboard players set ?superstate main.state 5