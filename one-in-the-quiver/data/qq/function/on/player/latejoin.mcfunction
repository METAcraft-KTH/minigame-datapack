# ============================================================
# qq:on/player/latejoin
# Called by: main:private/call/latejoin
# Executor:  Player who joined after game start
# ============================================================

# Not an elimination game: drop them into the current mode
tellraw @s {"text":"One in the Quiver is in progress! Get kills to earn 💎.","color":"yellow"}
function qq:join
