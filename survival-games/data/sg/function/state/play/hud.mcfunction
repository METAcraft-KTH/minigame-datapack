# ============================================================
# sg:state/play/hud
# Called by: sg:state/play/tick
# Executor:  Server
# Preconditions: #alive sg.temp is set
# ============================================================

scoreboard players operation #ticks main.temp = #play_ticks sg.state
scoreboard players operation #ticks main.temp -= ?phase_timer sg.timer
execute store result score #min sg.temp run compute default integer main:time/min
execute store result score #sec_tens sg.temp run compute default integer main:time/sec_tens
execute store result score #sec_ones sg.temp run compute default integer main:time/sec_ones

title @a actionbar [{text:"Round ",color:"gold"},{score:{name:"?round",objective:"sg.state"}},"/",{score:{name:"#rounds",objective:"sg.state"}},{text:" | ",color:"gray"},{score:{name:"#alive",objective:"sg.temp"},color:"green"},{text:" alive",color:"green"},{text:" | ",color:"gray"},{score:{name:"#min",objective:"sg.temp"}},":",{score:{name:"#sec_tens",objective:"sg.temp"}},{score:{name:"#sec_ones",objective:"sg.temp"}}]
