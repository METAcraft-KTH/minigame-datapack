# ============================================================
# tnttag:state/ingame_tag/explode
# Called by: state/ingame_tag/tick
# Executor:  TNT holder whose fuse hit 0, at their position
#
# Kills the holder and sets off a creeper explosion on them,
# which blows up anyone else close enough (walls block it).
# The creeper explodes later this same tick, and MAIN turns
# its victims into spectators on the next one, so the payout
# waits 5 ticks to see who survived.
# ============================================================

kill @s
summon creeper ~ ~1 ~ {Fuse:0s}
execute summon marker run function tnttag:state/ingame_tag/queue {item:"payout",delay:5}
