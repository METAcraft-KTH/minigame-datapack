# ============================================================
# Called by: _tick
# Executor:  Player who rejoined the server
# 
# Lets the game figure out what to do with players who
# disconnected and rejoined, whether or not it was
# in the middle of a game.
# 
# ============================================================

function main:private/call/macro/rejoin with storage main:game display[-1]
