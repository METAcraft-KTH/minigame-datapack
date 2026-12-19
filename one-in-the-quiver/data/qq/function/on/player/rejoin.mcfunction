# ============================================================
# qq:on/player/rejoin
# Called by: MAIN on reconnect during gameplay
# Executor: Rejoining player
# ============================================================

execute unless score ?superstate main.state matches 3 run return 0
execute unless score @s main.iwashere matches 1 run return 0

function qq:join
