# ============================================================
# qq:states/ingame/on_kill
# Called by: advancement qq:on_kill
# Executor:  Player who killed another player
# ============================================================

advancement revoke @s only qq:on_kill
execute unless score ?superstate main.state matches 3 run return 0
execute unless score ?state qq.game = state.ingame qq.config run return 0

execute if score mode qq.config matches 0 run function qq:states/ingame/give_arrow
execute if score mode qq.config matches 2 run function qq:states/ingame/give_arrow

scoreboard players add @s qq.Points 1
scoreboard players add @s qq.stats.kills 1
experience add @s 1 levels
effect give @s instant_health 1 9

# --- POINTS ---
# 20 💎 per kill up to 20 kills in this mode, 3 💎 after that
execute if score @s qq.Points matches 21.. run return run function main:api/give_points {points:3,reason:"Kill"}
function main:api/give_points {points:20,reason:"Kill"}

# Bonus for reaching 20 kills, bigger the earlier you get there (#num20kills resets every mode)
execute unless score @s qq.Points matches 20 run return 0
scoreboard players add #num20kills qq.temp 1
tellraw @a ["",{"selector":"@s","bold":true,"color":"yellow"},{"text":" is number ","color":"gold"},{"score":{"name":"#num20kills","objective":"qq.temp"}},{"text":" to reach 20 kills!","color":"gold"}]

execute if score #num20kills qq.temp matches 8.. run return run function main:api/give_points {points:20,reason:"Reached 20 kills"}
execute if score #num20kills qq.temp matches 7 run return run function main:api/give_points {points:40,reason:"7th to reach 20 kills"}
execute if score #num20kills qq.temp matches 6 run return run function main:api/give_points {points:60,reason:"6th to reach 20 kills"}
execute if score #num20kills qq.temp matches 5 run return run function main:api/give_points {points:80,reason:"5th to reach 20 kills"}
execute if score #num20kills qq.temp matches 4 run return run function main:api/give_points {points:90,reason:"4th to reach 20 kills"}
execute if score #num20kills qq.temp matches 3 run return run function main:api/give_points {points:100,reason:"3rd to reach 20 kills"}
execute if score #num20kills qq.temp matches 2 run return run function main:api/give_points {points:110,reason:"2nd to reach 20 kills"}
execute if score #num20kills qq.temp matches 1 run return run function main:api/give_points {points:125,reason:"1st to reach 20 kills"}
