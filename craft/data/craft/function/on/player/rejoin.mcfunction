# ============================================================
# craft:on/player/rejoin
# Called by: main:private/call/rejoin
# Executor:  Player who reconnected (including first-time joiners)
# ============================================================

execute if entity @s[tag=!admin] run gamemode survival @s
