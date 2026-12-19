# ============================================================
# qq:events/killed_by_melee
# Called by: advancement qq:killed_by_melee
# Executor:  Player who was just killed by another player, not by a projectile
# ============================================================

advancement revoke @s only qq:killed_by_melee

data modify storage qq:temp weapon set value {text:"🗡"}
function qq:death_message
