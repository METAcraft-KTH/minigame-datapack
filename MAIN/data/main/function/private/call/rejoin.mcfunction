# ============================================================
# Called by: _tick
# Executor:  Player who rejoined the server
# 
# Lets the game figure out what to do with players who
# disconnected and rejoined, whether or not it was
# in the middle of a game.
# 
# ============================================================

# spleef plays its own music, so only stop it for other games
#   main:temp namespace is the current game, copied there by superstate/1/macro_get_intro
execute unless data storage main:temp {namespace:"spleef"} run function spleefmusic:sans/stop

function main:private/call/macro/rejoin with storage main:game display[-1]
