# ============================================================
# tnttag:state/ingame_tag/payout
# Called by: state/ingame_tag/tick, 5 ticks after an explosion
# Executor:  The explosion's tnttag.pending_payout marker
#
# Everyone still alive survived the blast. Dead players are
# in spectator by now (on/player/death).
# ============================================================

execute as @a[tag=!admin,gamemode=adventure] run function main:api/give_points {points:20,reason:"Survived an explosion"}
execute as @a[tag=!admin,gamemode=adventure,team=tnttag.has_diamond] run function main:api/give_points {points:30,reason:"Held the diamond block"}
kill @s
