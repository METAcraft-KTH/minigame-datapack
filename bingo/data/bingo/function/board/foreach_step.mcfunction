# ============================================================
# bingo:board/foreach_step
# Called by: bingo:board/foreach, itself (25 deep at most)
# Macro args: {fn:"bingo:..."}
# ============================================================

$function $(fn) with storage bingo:tmp todo[0]
data remove storage bingo:tmp todo[0]
$execute if data storage bingo:tmp todo[0] run function bingo:board/foreach_step {fn:"$(fn)"}
