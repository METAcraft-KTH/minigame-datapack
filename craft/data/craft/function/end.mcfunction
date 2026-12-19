# ============================================================
# craft:end
# Called by: craft:on/gametick, when time runs out
# Executor:  Server
# ============================================================

kill @e[tag=craft.shop]
bossbar set craft:timer visible false
function main:api/end_game
