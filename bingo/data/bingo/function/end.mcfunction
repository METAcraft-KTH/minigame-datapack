# ============================================================
# bingo:end
# Called by: bingo:on/gametick, when time runs out
# Executor:  Server
# ============================================================

posteffect clear @a[tag=bingo.player]
bossbar set bingo:timer visible false
forceload remove 847 -11933 853 -11927
function bingo:board/foreach {fn:"bingo:board/untag"}
tag @a remove bingo.player
function main:api/end_game
