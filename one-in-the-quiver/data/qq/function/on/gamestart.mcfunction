# ============================================================
# qq:on/gamestart
# Called by: MAIN when superstate changes to 3
# Executor: Server
# ============================================================

# Optional external init hook
#function #qq:init

# Reset mode sequence at the start of this minigame
scoreboard players set mode qq.config 0

# Reset per-match counters
scoreboard players reset * qq.stats.kills
scoreboard players set @a[tag=!admin] qq.time_alive 200
scoreboard players set @a[tag=!admin] qq.in_state 0
tag @a remove qq.dead

# Arm the kill trigger so a leftover grant can't block a player's kills
advancement revoke @a only qq:on_kill
advancement revoke @a only qq:killed_by_projectile
advancement revoke @a only qq:killed_by_melee

# Start gameplay loop at pregame phase
function qq:states/pregame/start
