# ============================================================
# sg:state/play/enter
# Called by: sg:state/prep/tick
# Executor:  Server
#
# Breaks the glass box. The fight lasts until one player is left,
# or #play_ticks.
# ============================================================

scoreboard players set ?phase sg.state 1
scoreboard players set ?phase_timer sg.timer 0

function sg:box/remove with storage sg:config box
gamerule pvp true

title @a times 0 30 10
title @a title {text:"Jump!",color:"aqua",bold:true}
title @a subtitle {text:"Glide down and find loot chests",color:"yellow"}
