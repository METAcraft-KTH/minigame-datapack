# ============================================================
# craft:second
# Called by: craft:on/gametick (every 20 ticks), craft:on/gamestart
# Executor:  Server
#
# Timer bossbar and keeping the orders subtitle on screen.
# ============================================================

scoreboard players operation #ticks main.temp = ?time_left craft.timer
execute store result score #min craft.temp run compute default integer main:time/min
execute store result score #sec_tens craft.temp run compute default integer main:time/sec_tens
execute store result score #sec_ones craft.temp run compute default integer main:time/sec_ones
bossbar set craft:timer name ["Time left: ",{score:{name:"#min",objective:"craft.temp"},color:"aqua"},{text:":",color:"aqua"},{score:{name:"#sec_tens",objective:"craft.temp"},color:"aqua"},{score:{name:"#sec_ones",objective:"craft.temp"},color:"aqua"}]
execute store result bossbar craft:timer value run scoreboard players get ?time_left craft.timer
bossbar set craft:timer players @a

function craft:hud
