# ============================================================
# craft:shop/remove_order
# Called by: craft:shop/deliver
# Macro args: an order ({id, ...})
#
# Moves the order from `orders` back to `available`.
# ============================================================

$data modify storage craft:data available append from storage craft:data orders[{id:"$(id)"}]
$data remove storage craft:data orders[{id:"$(id)"}]
