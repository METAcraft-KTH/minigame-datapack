# ============================================================
# exact:state/ingame_wait/tick
# Called every tick during wait phase
# Count down and check for phase transition
# (6 seconds = 120 ticks)
# ============================================================

# Clear inventories and XP every tick, not just on enter: /clear misses an open
# crafting table's grid, and those items return to the inventory only once the
# table is removed and the screen closes, a tick later.
# Must stay above the exit call, which hands out the next round's kit.
clear @a[tag=!admin]
xp set @a[tag=!admin] 0 levels
xp set @a[tag=!admin] 0 points

# Check if wait duration (120 ticks) has passed
execute if score ?phase_timer exact.timer matches 120.. run function exact:state/ingame_wait/exit

# countdown
bossbar set exact:timer players @a
bossbar set exact:timer color white
bossbar set exact:timer name "Awaiting instructions..."
bossbar set exact:timer max 120
bossbar set exact:timer value 000