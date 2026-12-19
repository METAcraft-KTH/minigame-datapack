# ============================================================
# tnttag:state/ingame_tag/queue
# Called by: state/ingame_tag/queue_many, on/player/death, state/ingame_tag/explode
# Executor:  A freshly summoned marker
# Macro args: {item:"tnt"|"diamond"|"payout",delay:<ticks>}
#
# The marker is a TNT or diamond block waiting to re-enter
# play, or an explosion waiting to pay out. tick handles it
# once its delay is up.
# ============================================================

tag @s add tnttag.pending
$tag @s add tnttag.pending_$(item)
$scoreboard players set @s tnttag.respawn $(delay)
