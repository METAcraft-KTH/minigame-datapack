# ============================================================
# spleef:state/break/tick
# Called by: spleef:on/gametick while ?phase = 2
# Executor:  Server
# ============================================================

scoreboard players remove ?timer spleef.timer 1

scoreboard players operation #ticks main.temp = ?timer spleef.timer
execute store result score #sec spleef.temp run compute default integer main:time/total_sec
title @a actionbar ["Next round in ",{score:{name:"#sec",objective:"spleef.temp"},color:"yellow"},"s"]

execute if score ?timer spleef.timer matches ..0 run function spleef:round/start
