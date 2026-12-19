# ============================================================
# sg:chest/place
# Called by: sg:chest/refill
# Executor:  Chest marker, at itself
# Macro args: marker data {block, facing, loot}
# ============================================================

$setblock ~ ~ ~ $(block)[facing=$(facing)]{LootTable:"$(loot)"}
