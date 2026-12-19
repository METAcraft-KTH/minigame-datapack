# ============================================================
# tnttag:respawn
# Called by: tnttag:_tick (10 s after death), on/player/latejoin
# Executor:  Player to (re)spawn
#
# Puts the player back into play at the map center
# with a full fuse.
# ============================================================

scoreboard players reset @s tnttag.respawn
scoreboard players set @s tnttag.fuse 200
effect clear @s blindness
title @s clear
tp @s 10000 100 60000
gamemode adventure @s[tag=!admin]
