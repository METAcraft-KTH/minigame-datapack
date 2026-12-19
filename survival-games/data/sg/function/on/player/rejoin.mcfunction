# ============================================================
# sg:on/player/rejoin
# Called by: main:private/call/rejoin
# Executor:  Player who reconnected (including first-time joiners)
#
# Only players who were alive in THIS round keep playing.
# ============================================================

execute if entity @s[tag=admin] run return 0
execute if entity @s[tag=sg.alive] if score @s sg.round = ?round sg.state run return 0

tag @s remove sg.alive
tag @s remove sg.dropping
gamemode spectator @s
