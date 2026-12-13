# ============================================================
# Called by: _tick
# Executor:  Player who joined the server AFTER game start
# 
# Lets the game figure out what to do with players who
# wasn't present when the game started.
# 
# ============================================================

function main:private/call/macro/latejoin with storage main:game display[-1]

scoreboard players set @s main.iwashere 1