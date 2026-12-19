# ============================================================
# bingo:hud
# Called by: bingo:on/gametick (every 20 ticks), bingo:on/gamestart
# Executor:  Server
#
# Bossbar counts down to the cage opening, then to the end.
# ============================================================

scoreboard players operation #ticks main.temp = ?time_left bingo.timer
execute if score #ticks main.temp matches 24001.. run scoreboard players remove #ticks main.temp 24000
execute store result score #min bingo.temp run compute default integer main:time/min
execute store result score #sec_tens bingo.temp run compute default integer main:time/sec_tens
execute store result score #sec_ones bingo.temp run compute default integer main:time/sec_ones
execute if score ?time_left bingo.timer matches 24001.. run bossbar set bingo:timer name ["Cage opens in: ",{score:{name:"#min",objective:"bingo.temp"},color:"yellow"},{text:":",color:"yellow"},{score:{name:"#sec_tens",objective:"bingo.temp"},color:"yellow"},{score:{name:"#sec_ones",objective:"bingo.temp"},color:"yellow"}]
execute if score ?time_left bingo.timer matches ..24000 run bossbar set bingo:timer name ["Time left: ",{score:{name:"#min",objective:"bingo.temp"},color:"aqua"},{text:":",color:"aqua"},{score:{name:"#sec_tens",objective:"bingo.temp"},color:"aqua"},{score:{name:"#sec_ones",objective:"bingo.temp"},color:"aqua"}]
execute store result bossbar bingo:timer value run scoreboard players get #ticks main.temp
bossbar set bingo:timer players @a
