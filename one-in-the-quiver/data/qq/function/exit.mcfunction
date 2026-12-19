# ============================================================
# qq:exit
# Called by: qq:states/postgame/next_mode, right before main:api/end_game
# Executor:  Server
#
# Cleans up what this game leaves behind. end_game itself already
# resets gamerules, team-leaves players and clears inventories.
# ============================================================

scoreboard players reset * qq.game
scoreboard players reset * qq.in_state
bossbar set qq:timer visible false
scoreboard objectives setdisplay sidebar

kill @e[type=arrow]
kill @e[type=trident]
kill @e[type=item]
team remove qq.players

tag @e remove hit
tag @a remove qq.dead
xp set @a 0 levels
xp set @a 0 points
