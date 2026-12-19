# ============================================================
# bingo:line
# Called by: bingo:collect
# Executor:  A player who just completed a row, column or diagonal
# ============================================================

scoreboard players add @s bingo.stats.lines 1
function main:api/give_points {points:125,reason:"Bingo! Completed a line"}
