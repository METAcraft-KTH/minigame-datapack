# ============================================================
# bingo:board/render
# Called by: gamestart, rejoin, latejoin, death, dimension change
# Executor:  A bingo player
#
# Redraws the whole board on @s from scratch. In between, the
# board is kept up to date cell by cell (bingo:board/update).
# ============================================================

posteffect clear @s
posteffect add @s hexathlon_bingo:board
function bingo:board/foreach {fn:"bingo:board/render_cell"}
