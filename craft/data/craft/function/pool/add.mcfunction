# ============================================================
# craft:pool/add
# Called by: craft:_load
# Macro args: {id, name, points, atlas, sprite}
#
# Adds one orderable item to the pool. icon is the text component
# shown for the order: the item sprite followed by its 💎 value.
# ============================================================

$data modify storage craft:data pool append value {id:"$(id)",points:$(points),reason:"Order: $(name)",icon:[{atlas:"minecraft:$(atlas)",sprite:"$(sprite)"},{text:"$(points)",color:"aqua"}]}
