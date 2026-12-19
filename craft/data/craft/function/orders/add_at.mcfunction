# ============================================================
# craft:orders/add_at
# Called by: craft:orders/add
# Macro args: {i} index into `available`
# ============================================================

$data modify storage craft:data orders append from storage craft:data available[$(i)]
$data remove storage craft:data available[$(i)]
