# ============================================================
# tnttag:state/ingame_tag/exit
# Called by: state/ingame_tag/tick, after 7 minutes
# Cleans up and hands control back to MAIN.
# ============================================================

bossbar set tnttag:white visible false
title @a clear
kill @e[type=marker,tag=tnttag.pending]
scoreboard players reset * tnttag.respawn
effect clear @a blindness

function main:api/end_game
