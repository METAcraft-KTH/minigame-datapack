# ============================================================
# qq:on/player/death
# Called by: MAIN on player death during gameplay
# Executor: Player who died
# ============================================================

execute unless score ?superstate main.state matches 3 run return 0

scoreboard players set @s qq.time_alive 0
tag @s add qq.dead

# Kill feed (vanilla death messages are off), then re-arm projectile detection
execute if entity @a[tag=on.attacker] run function qq:death_message
advancement revoke @s only qq:died_to_projectile

execute if score ?state qq.game = state.pregame qq.config run function qq:states/pregame/while_dead
execute if score ?state qq.game = state.ingame qq.config run function qq:states/ingame/while_dead
execute if score ?state qq.game = state.postgame qq.config run function qq:states/postgame/while_dead
