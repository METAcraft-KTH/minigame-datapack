# ============================================================
# bingo:line
# Called by: bingo:collect
# Executor:  A player who just completed a row, column or diagonal
# ============================================================

scoreboard players add @s bingo.stats.lines 1
tellraw @a ["",{selector:"@s"},{text:" got a Bingo! (completed a line)",color:"gold",bold:true}]
execute if score @s bingo.stats.lines matches 1 run tellraw @a ["",{selector:"@s"}," has gotten ",{score:{name:"@s",objective:"bingo.stats.lines"},color:"gold"}," Bingo!"]
execute if score @s bingo.stats.lines matches 2.. run tellraw @a ["",{selector:"@s"}," has gotten ",{score:{name:"@s",objective:"bingo.stats.lines"},color:"gold"}," Bingos!"]
function main:api/give_points {points:125,reason:"Bingo! Completed a line"}
