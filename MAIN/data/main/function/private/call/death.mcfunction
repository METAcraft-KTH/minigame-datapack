# ============================================================
# Called by: _tick
# Executor:  Player who died
# 
# Lets the game figure out what to do with players who
# died. The killer can be selected with "execute on attacker"
# or better yet, [tag=on.attacker]
# 
# ============================================================

tag @a remove on.attacker
execute on attacker run tag @s add on.attacker

function main:private/call/macro/death with storage main:game display[-1]

tag @a remove on.attacker
