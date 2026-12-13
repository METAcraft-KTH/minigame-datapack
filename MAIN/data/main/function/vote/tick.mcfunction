# ============================================================
# Called by: main:superstate/1/tick (each tick, while ?vote_open is 1)
# Executor:  Server
# 
# Draws the vote grid for anyone who doesn't have it,
# and turns clicks on it into votes.
# 
# Creative players are skipped: the creative inventory is
# handled on the client, so the server can't see clicks there.
# 
# ============================================================

# an intact grid has exactly 27 grid items. fewer means something was clicked, or there's no grid yet.
execute as @a[gamemode=!creative,gamemode=!spectator] store result score @s main.temp if items entity @s inventory.* *[custom_data~{main_vote_item:1b}]
execute as @a[gamemode=!creative,gamemode=!spectator,scores={main.temp=..26}] run function main:vote/check

# dropped grid items would pile up
execute as @e[type=item] if items entity @s contents *[custom_data~{main_vote_item:1b}] run kill @s
