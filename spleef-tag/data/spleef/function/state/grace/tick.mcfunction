# ============================================================
# spleef:state/grace/tick
# Called by: spleef:on/gametick while ?phase = 0
# Executor:  Server
# ============================================================

scoreboard players remove ?timer spleef.timer 1

# no falling off yet
execute as @a[tag=spleef.alive] if predicate {type:"entity_properties",entity:"this",predicate:{"minecraft:location":{position:{y:{max:5}}}}} run tp @s 30021 31 50021

# countdown
scoreboard players operation #ticks main.temp = ?timer spleef.timer
execute store result score #sec spleef.temp run compute default integer main:time/total_sec
title @a actionbar ["Spread out! Spleef starts in ",{score:{name:"#sec",objective:"spleef.temp"},color:"yellow"},"s"]
execute if score ?timer spleef.timer matches 60 run title @a title {text:"3",color:"green"}
execute if score ?timer spleef.timer matches 40 run title @a title {text:"2",color:"green"}
execute if score ?timer spleef.timer matches 20 run title @a title {text:"1",color:"green"}
execute if score ?timer spleef.timer matches 60 as @a at @s run playsound block.note_block.pling master @s ~ ~ ~
execute if score ?timer spleef.timer matches 40 as @a at @s run playsound block.note_block.pling master @s ~ ~ ~
execute if score ?timer spleef.timer matches 20 as @a at @s run playsound block.note_block.pling master @s ~ ~ ~

execute if score ?timer spleef.timer matches ..0 run function spleef:state/play/enter
