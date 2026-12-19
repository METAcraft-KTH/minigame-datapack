# ============================================================
# bingo:board/foreach
# Macro args: {fn:"bingo:..."}
# Executor:  Inherited
#
# Runs fn once per board cell, with that cell's entry
# ({id,r,c,item,name,n,label}) as macro args. While it runs,
# the current entry is also at bingo:tmp todo[0].
# ============================================================

data modify storage bingo:tmp todo set from storage bingo:data cells
$function bingo:board/foreach_step {fn:"$(fn)"}
