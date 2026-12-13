# ============================================================
# Called by: main:vote/render, with main:temp vote
# Executor:  Player who has voted
# 
# ============================================================

$data modify storage main:temp vote.pane set from storage main:game all[{id:$(id)}].color
