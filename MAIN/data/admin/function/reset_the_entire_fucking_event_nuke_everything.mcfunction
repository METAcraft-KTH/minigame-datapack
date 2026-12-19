# ============================================================
# admin:reset_the_entire_fucking_event_nuke_everything
# Called by: an admin, by hand
# Executor:  Any
#
# Puts the event back to a fresh superstate 0, as if MAIN
# had never run. Safe to run from any superstate.
# Does NOT touch blocks or the minigame packs' own state.
#
# ============================================================

# --- STOP ANYTHING STILL SCHEDULED ---
schedule clear main:superstate/5/announce_winner
schedule clear main:superstate/5/print_groups_sum
schedule clear main:superstate/5/print_groups_kattis
kill @e[type=marker,tag=main.rank.group]

# --- MAIN'S ENTITIES AND BOSSBAR ---
kill @e[type=block_display,tag=main.camera]
bossbar remove main:timer

# --- PLAYERS ---
# done before the objectives go, so everything still resolves.
execute as @a run function main:private/stop_cutscene
execute as @a[tag=!admin] run function main:util/reset_player
team leave @a[tag=!admin]
spawnpoint @a[tag=!admin] 0 64 50000
tp @a[tag=!admin] 0 64 50000
setworldspawn 0 64 50000
execute as @a run function main:team/clear
tag @a remove main.team_locked
tag @a remove main.outro.best
tag @a remove main.rank.todo
tag @a remove on.attacker

# --- GAMERULES (lobby baseline) ---
function main:util/reset_gamerules
gamerule fall_damage false

# --- SCOREBOARDS ---
# removing an objective deletes all its scores, so no reset * needed.
scoreboard objectives remove main.const
scoreboard objectives remove main.state
scoreboard objectives remove main.time
scoreboard objectives remove main.id
scoreboard objectives remove main.iwashere
scoreboard objectives remove main.temp
scoreboard objectives remove main.temp.stat
scoreboard objectives remove main.temp.rank
scoreboard objectives remove main.points
scoreboard objectives remove main.stars
scoreboard objectives remove main.stars.total
scoreboard objectives remove admin.groups
scoreboard objectives remove main.disconnect
scoreboard objectives remove main.death
scoreboard objectives remove main.used_cos
scoreboard objectives remove main.team
scoreboard objectives remove main.team_pick
scoreboard objectives remove main.vote

# banked 💎 and ⭐ per game, made by main:superstate/4/macro_bank_points.
# ponytail: hardcoded, add a line pair here when adding a game to main:game all.
scoreboard objectives remove main.points.tnttag
scoreboard objectives remove main.stars.tnttag
scoreboard objectives remove main.points.tgttos
scoreboard objectives remove main.stars.tgttos
scoreboard objectives remove main.points.spleef
scoreboard objectives remove main.stars.spleef
scoreboard objectives remove main.points.exact
scoreboard objectives remove main.stars.exact
scoreboard objectives remove main.points.bingo
scoreboard objectives remove main.stars.bingo
scoreboard objectives remove main.points.craft
scoreboard objectives remove main.stars.craft
scoreboard objectives remove main.points.mingle
scoreboard objectives remove main.stars.mingle
scoreboard objectives remove main.points.qq
scoreboard objectives remove main.stars.qq
scoreboard objectives remove main.points.sg
scoreboard objectives remove main.stars.sg

# --- STORAGE ---
data remove storage main:game pool
data remove storage main:game display
data remove storage main:temp vote
data remove storage main:temp votes

# --- START OVER ---
# next tick, so _load re-creates everything from scratch (superstate 0, new IDs, bossbar...).
schedule function main:_load 1t
