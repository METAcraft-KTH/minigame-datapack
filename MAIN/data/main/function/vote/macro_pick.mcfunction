# ============================================================
# Called by: main:vote/close, with main:temp vote
# Executor:  Server
# 
# Moves the winning game from the pool to the end of display.
# 
# ============================================================

$data modify storage main:game display append from storage main:game pool[{id:$(id)}]
$data remove storage main:game pool[{id:$(id)}]
