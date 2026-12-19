# ============================================================
# tnttag:state/ingame_tag/queue_many
# Called by: state/ingame_tag/enter, recursively
# Macro args: {item:"tnt"|"diamond"}
#
# Queues #n tnttag.temp items to be handed out right away.
# ============================================================

$execute positioned 10000 100 60000 summon marker run function tnttag:state/ingame_tag/queue {item:"$(item)",delay:0}
scoreboard players remove #n tnttag.temp 1
$execute if score #n tnttag.temp matches 1.. run function tnttag:state/ingame_tag/queue_many {item:"$(item)"}
