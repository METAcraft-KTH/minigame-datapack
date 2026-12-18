# ============================================================
# Called by: The minigame, when the game ends.
#
# Set everyone to spectator and set superstate to 4.
# 
# ============================================================

# just in case someone calls this by accident
execute unless score ?superstate main.state matches 3 run return 0

function main:util/reset_gamerules
gamerule fall_damage false

team leave @a[tag=!admin]
clear @a[tag=!admin]
spawnpoint @a[tag=!admin] 0 64 50000
setworldspawn 0 64 50000

title @a times 0 60 40
title @a title {text:"GAME!",color:"red",bold:true}
title @a subtitle ""
execute as @a at @s run playsound entity.ender_dragon.growl master @s ~ ~ ~ 1

# --- TURN THIS GAME'S 💎 INTO ★ ---
function main:superstate/4/macro_bank_points with storage main:game display[-1]

# --- BEGIN SUPERSTATE 4 ---
scoreboard players set ?supertimer main.time 0
scoreboard players set ?superstate main.state 4