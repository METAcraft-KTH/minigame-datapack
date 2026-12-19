# ============================================================
# qq:join
# Called by: qq:on/player/rejoin, qq:on/player/latejoin
# Executor:  Player joining mid-game
# ============================================================

# Make sure this player has state for this run
execute unless score @s qq.time_alive matches -2147483648..2147483647 run scoreboard players set @s qq.time_alive 200
execute unless score @s qq.in_state matches 1.. run scoreboard players set @s qq.in_state 0

# Route to the active phase's join handler
execute if score ?state qq.game = state.pregame qq.config run function qq:states/pregame/join
execute if score ?state qq.game = state.ingame qq.config run function qq:states/ingame/join
execute if score ?state qq.game = state.postgame qq.config run function qq:states/postgame/join
