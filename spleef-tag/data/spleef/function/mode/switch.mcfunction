# ============================================================
# spleef:mode/switch
# Called by: spleef:state/play/enter, spleef:state/play/tick
# Executor:  Server
#
# Picks a random mode other than the current one, lasting
# 10-30 seconds, and hands out its items.
# ============================================================

# roll 1..3 and skip over the current mode (first roll: any of 1..4)
execute store result score #roll spleef.temp run random value 1..4
execute if score ?mode spleef.state matches 1.. store result score #roll spleef.temp run random value 1..3
execute if score ?mode spleef.state matches 1.. if score #roll spleef.temp >= ?mode spleef.state run scoreboard players add #roll spleef.temp 1
scoreboard players operation ?mode spleef.state = #roll spleef.temp

execute store result score ?mode_timer spleef.timer run random value 200..600

kill @e[type=marker,tag=spleef.tntrun]
execute as @a[tag=spleef.alive] run function spleef:mode/give

# announce
title @a times 0 40 10
execute if score ?mode spleef.state matches 1 run title @a title {text:"SPLEEF",color:"gold",bold:1b}
execute if score ?mode spleef.state matches 1 run title @a subtitle "Mine the floor!"
execute if score ?mode spleef.state matches 2 run title @a title {text:"BOW SPLEEF",color:"aqua",bold:1b}
execute if score ?mode spleef.state matches 2 run title @a subtitle "Arrows break blocks!"
execute if score ?mode spleef.state matches 3 run title @a title {text:"TNT RUN",color:"red",bold:1b}
execute if score ?mode spleef.state matches 3 run title @a subtitle "Keep moving!"
execute if score ?mode spleef.state matches 4 run title @a title {text:"SPLEGG",color:"yellow",bold:1b}
execute if score ?mode spleef.state matches 4 run title @a subtitle "Eggs break blocks!"
execute if score ?mode spleef.state matches 1 run tellraw @a ["",{text:"» Now playing: ",color:"gray"},{text:"Spleef",color:"gold",bold:1b}]
execute if score ?mode spleef.state matches 2 run tellraw @a ["",{text:"» Now playing: ",color:"gray"},{text:"Bow Spleef",color:"aqua",bold:1b}]
execute if score ?mode spleef.state matches 3 run tellraw @a ["",{text:"» Now playing: ",color:"gray"},{text:"TNT Run",color:"red",bold:1b}]
execute if score ?mode spleef.state matches 4 run tellraw @a ["",{text:"» Now playing: ",color:"gray"},{text:"Splegg",color:"yellow",bold:1b}]
execute as @a at @s run playsound entity.player.levelup master @s ~ ~ ~
