# ============================================================
# qq:events/killed_by_projectile
# Called by: advancement qq:killed_by_projectile
# Executor:  Player who was just killed by another player's projectile
# ============================================================

advancement revoke @s only qq:killed_by_projectile

# Tridents only exist in mode 3
data modify storage qq:temp weapon set value {text:")>",strikethrough:true}
execute if score mode qq.config matches 3 run data modify storage qq:temp weapon set value {text:"🔱"}
function qq:death_message
