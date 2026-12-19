# ============================================================
# bingo:on/gamestart
# Called by: main:private/call/gamestart (once)
# Executor:  Server
#
# Players are in the cage, in adventure (so they can't break
# out). bingo:open lets them out after 20 seconds.
# ============================================================

function bingo:board/reset
function bingo:board/foreach {fn:"bingo:board/untag"}
tag @a remove bingo.player
tag @a[tag=!admin] add bingo.player

scoreboard players set ?time_left bingo.timer 24400
scoreboard players reset * bingo.stats.items
scoreboard players reset * bingo.stats.lines
scoreboard players reset * bingo.stats.first

# --- VANILLA SURVIVAL ---
# Everything the event baseline (main:util/reset_gamerules) changes
# goes back to vanilla, except keep_inventory and immediate_respawn.
difficulty easy
time set day
gamerule entity_drops true
gamerule block_drops true
gamerule mob_drops true
gamerule natural_health_regeneration true
gamerule advance_time true
gamerule advance_weather true
gamerule mob_griefing true
gamerule show_death_messages true
gamerule respawn_radius 10
gamerule locator_bar true
gamerule random_tick_speed 3
gamerule show_advancement_messages true
gamerule mob_explosion_drop_decay true
gamerule block_explosion_drop_decay true
gamerule spread_vines true
gamerule fire_spread_radius_around_player 128
gamerule raids true
gamerule spawn_mobs true
gamerule spawn_phantoms true
gamerule spawn_patrols true
gamerule spawn_wandering_traders true
gamerule spawn_wardens true
gamerule spawner_blocks_work true

# --- CAGE ---
# 7x7 around the player start (850 107 -11930): obsidian floor (y106)
# and roof (y110), iron bar walls (y107-109). fill hollow also clears
# whatever terrain was inside.
fill 847 106 -11933 853 110 -11927 minecraft:obsidian hollow
fill 847 107 -11933 853 109 -11927 minecraft:iron_bars replace minecraft:obsidian

execute as @a[tag=bingo.player] run function main:util/reset_player
spawnpoint @a[tag=bingo.player] 850 107 -11930

advancement revoke @a only bingo:inventory_changed
advancement revoke @a only bingo:changed_dimension

execute as @a[tag=bingo.player] run function bingo:board/render

bossbar set bingo:timer max 400
bossbar set bingo:timer visible true
function bingo:hud
