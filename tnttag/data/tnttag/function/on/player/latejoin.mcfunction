# ============================================================
# Called by: main:private/call/latejoin
# Executor:  Player who joined the server after game start
# 
# Triggers on late join in the middle of a game.
# Generally a good idea to fill them in on how the
# game works using tellraw, or boot them
# to spectator if it's an elimination-type game.
# 
# ============================================================

# not an elimination game: drop them into the arena with a full fuse
function tnttag:respawn
tellraw @s {text:"TNT Tag is in progress! Pass on the TNT before your fuse runs out.",color:"yellow"}
