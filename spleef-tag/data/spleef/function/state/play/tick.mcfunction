# ============================================================
# spleef:state/play/tick
# Called by: spleef:on/gametick while ?phase = 1
# Executor:  Server
# ============================================================

scoreboard players add ?timer spleef.timer 1
scoreboard players add @a[tag=spleef.alive] spleef.stats.time 1

# --- WIN CHECK ---
# on/player/death (called by MAIN before this) has already untagged anyone who died.
# ponytail: a game started with 1 player only ends when they fall, so it can be tested solo
execute store result score #alive spleef.temp if entity @a[tag=spleef.alive]
execute if score #alive spleef.temp matches 0 run return run function spleef:round/end
execute if score #alive spleef.temp matches 1 if score ?start_count spleef.state matches 2.. run return run function spleef:round/end

# below the bottom floor = out (on/player/death takes it from here)
execute as @a[tag=spleef.alive] if predicate {type:"entity_properties",entity:"this",predicate:{"minecraft:location":{position:{y:{max:5}}}}} run kill @s

# --- MODE SWITCHING ---
scoreboard players remove ?mode_timer spleef.timer 1
execute if score ?mode_timer spleef.timer matches 100 run tellraw @a {text:"⚠ The mode changes in 5 seconds!",color:"yellow",bold:1b}
execute if score ?mode_timer spleef.timer matches 100 as @a at @s run playsound block.note_block.bell master @s ~ ~ ~
execute if score ?mode_timer spleef.timer matches ..0 run function spleef:mode/switch

# --- TNT RUN ---
execute if score ?mode spleef.state matches 3 run function spleef:mode/tntrun

# --- SPLEGG: eggs never run out ---
execute if score ?mode spleef.state matches 4 as @a[tag=spleef.alive] if items entity @s weapon.mainhand snowball run item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:16}
execute if score ?mode spleef.state matches 4 as @a[tag=spleef.alive] if items entity @s weapon.offhand snowball run item modify entity @s weapon.offhand {type:"minecraft:set_count",count:16}

# --- PROJECTILES (every mode, so shots fired just before a switch still land) ---
# bow spleef: a landed arrow clears the blocks within 0.1 of itself
execute at @e[type=arrow,nbt={inGround:1b}] run fill ~-.1 ~-.1 ~-.1 ~.1 ~.1 ~.1 air replace #spleef:breakable
kill @e[type=arrow,nbt={inGround:1b}]
# splegg: each egg gets a tracker riding it, see splegg/tick
execute as @e[type=snowball,tag=!spleef.egg] at @s run function spleef:splegg/track
execute as @e[type=item_display,tag=spleef.egg_tracker] at @s run function spleef:splegg/tick

# --- HUD (every 0.5 s) ---
scoreboard players operation #mod spleef.temp = ?timer spleef.timer
scoreboard players operation #mod spleef.temp %= #10 main.const
execute if score #mod spleef.temp matches 0 run title @a actionbar [{score:{name:"#alive",objective:"spleef.temp"},color:"yellow"}," players left"]
