# ============================================================
# sg:box/set_start_coords
# Called by: sg:_load
# Executor:  Server
# Macro args: storage sg:config box {x,y,z}
#
# MAIN teleports everyone here at game start, so round 1 starts
# inside the box. Dead players also respawn here (spectator).
# ============================================================

$data modify storage main:intro sg.player_starting_coords set value "$(x) $(y) $(z)"
