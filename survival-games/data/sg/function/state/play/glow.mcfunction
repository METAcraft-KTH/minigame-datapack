# ============================================================
# sg:state/play/glow
# Called by: sg:state/play/tick, once, at #glow_ticks
# Executor:  Server
# ============================================================

effect give @a[tag=sg.alive] minecraft:glowing infinite 0 true
title @a times 5 40 10
title @a title ""
title @a subtitle {text:"Everyone is glowing!",color:"white",bold:true}
