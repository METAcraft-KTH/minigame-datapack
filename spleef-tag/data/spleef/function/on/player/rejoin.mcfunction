# ============================================================
# spleef:on/player/rejoin
# Called by: main:private/call/rejoin
# Executor:  Player who reconnected (incl. first-time joiners)
# ============================================================

# late joiners are handled in on/player/latejoin
execute unless score @s main.iwashere matches 1 run return 0

# still in: the mode may have changed while they were gone
execute if entity @s[tag=spleef.alive] if score ?phase spleef.state matches 1 run function spleef:mode/give
execute if entity @s[tag=spleef.alive] run return 0

gamemode spectator @s
