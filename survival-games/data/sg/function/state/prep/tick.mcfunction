# ============================================================
# sg:state/prep/tick
# Called by: sg:on/gametick
# Executor:  Server
# ============================================================

scoreboard players add ?phase_timer sg.timer 1

scoreboard players operation #ticks main.temp = #prep_ticks sg.state
scoreboard players operation #ticks main.temp -= ?phase_timer sg.timer
execute store result score #sec sg.temp run compute default integer main:time/total_sec
title @a actionbar [{text:"Glass breaks in ",color:"yellow"},{score:{name:"#sec",objective:"sg.temp"}},"s"]

execute if score ?phase_timer sg.timer >= #prep_ticks sg.state run function sg:state/play/enter
