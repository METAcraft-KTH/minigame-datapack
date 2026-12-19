# ============================================================
# tnttag:state/ingame_tag/tick
# Called every tick during the 7-minute game (8400 ticks)
# ============================================================

# game over after 7 minutes
execute if score ?phase_timer tnttag.timer matches 8400.. run return run function tnttag:state/ingame_tag/exit

# --- FUSES ---
# TNT burns your fuse, the diamond block slowly refills it at 1/5 speed (up to 10.00 s)
scoreboard players remove @a[tag=!admin,gamemode=adventure,team=tnttag.has_tnt] tnttag.fuse 1
scoreboard players operation #refill tnttag.temp = ?phase_timer tnttag.timer
scoreboard players operation #refill tnttag.temp %= #5 main.const
execute if score #refill tnttag.temp matches 0 run scoreboard players add @a[tag=!admin,gamemode=adventure,team=tnttag.has_diamond] tnttag.fuse 1
scoreboard players operation @a[team=tnttag.has_diamond] tnttag.fuse < #200 main.const
execute as @a[tag=!admin,gamemode=adventure,team=tnttag.has_tnt,scores={tnttag.fuse=..0}] at @s run function tnttag:state/ingame_tag/explode

# --- LOST ITEMS RE-ENTER PLAY, PAYOUTS ---
# runs before tnttag:_tick respawns players, so whoever lost the item
# can't get it straight back on the tick they respawn
scoreboard players remove @e[type=marker,tag=tnttag.pending] tnttag.respawn 1
execute as @e[type=marker,tag=tnttag.pending_tnt,scores={tnttag.respawn=..0}] run function tnttag:state/ingame_tag/give_tnt
execute as @e[type=marker,tag=tnttag.pending_diamond,scores={tnttag.respawn=..0}] run function tnttag:state/ingame_tag/give_diamond
# explosion payouts (queued by explode)
execute as @e[type=marker,tag=tnttag.pending_payout,scores={tnttag.respawn=..0}] run function tnttag:state/ingame_tag/payout

# --- HUD ---
execute as @a[tag=!admin,gamemode=adventure] run function tnttag:state/ingame_tag/hud

scoreboard players set #ticks main.temp 8400
scoreboard players operation #ticks main.temp -= ?phase_timer tnttag.timer
execute store result bossbar tnttag:white value run scoreboard players get #ticks main.temp
execute store result score #min tnttag.temp run compute default integer main:time/min
execute store result score #sec_tens tnttag.temp run compute default integer main:time/sec_tens
execute store result score #sec_ones tnttag.temp run compute default integer main:time/sec_ones
bossbar set tnttag:white players @a
bossbar set tnttag:white name ["Time left: ",{score:{name:"#min",objective:"tnttag.temp"}},":",{score:{name:"#sec_tens",objective:"tnttag.temp"}},{score:{name:"#sec_ones",objective:"tnttag.temp"}}]
