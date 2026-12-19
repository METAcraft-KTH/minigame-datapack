# ============================================================
# tnttag:update_moved
# Called by: tnttag:_tick, once per second
#
# tnttag.moved is a decaying sum of how far each player
# walked/sprinted (cm), plus 100 per jump to catch
# sprint-jumping (airborne distance isn't walk/sprint).
# Every second it keeps 4/5 of its value.
# Standing still → ~0, sprinting with speed II → ~4000.
# Used by state/ingame_tag/give_* to pick who gets lost items.
# ============================================================

scoreboard players operation @a tnttag.moved *= #4 main.const
scoreboard players operation @a tnttag.moved /= #5 main.const
execute as @a run scoreboard players operation @s tnttag.moved += @s tnttag.walk
execute as @a run scoreboard players operation @s tnttag.moved += @s tnttag.sprint
scoreboard players operation @a tnttag.jump *= #100 main.const
execute as @a run scoreboard players operation @s tnttag.moved += @s tnttag.jump
scoreboard players reset @a tnttag.walk
scoreboard players reset @a tnttag.sprint
scoreboard players reset @a tnttag.jump
