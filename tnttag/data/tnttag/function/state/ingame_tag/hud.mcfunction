# ============================================================
# tnttag:state/ingame_tag/hud
# Called by: state/ingame_tag/tick, every tick
# Executor:  Living player
#
# Shows the player's fuse as ss.dd in their subtitle:
# red ▼ while it burns (TNT), aqua ▲ while it refills
# (diamond block), white otherwise.
# ============================================================

scoreboard players operation #ticks main.temp = @s tnttag.fuse
execute store result score #sec tnttag.temp run compute default integer main:time/exact/total_sec
execute store result score #ht tnttag.temp run compute default integer main:time/exact/hundredths_tens
execute store result score #ho tnttag.temp run compute default integer main:time/exact/hundredths_ones

# the first element of a text array styles the rest.
# a subtitle only shows together with a title, so send an empty one every tick
title @s times 0 10 0
execute if entity @s[team=tnttag.has_tnt] run title @s subtitle [{text:"▼ ",color:"red"},{score:{name:"#sec",objective:"tnttag.temp"}},".",{score:{name:"#ht",objective:"tnttag.temp"}},{score:{name:"#ho",objective:"tnttag.temp"}},"s"]
execute if entity @s[team=tnttag.has_diamond] run title @s subtitle [{text:"▲ ",color:"aqua"},{score:{name:"#sec",objective:"tnttag.temp"}},".",{score:{name:"#ht",objective:"tnttag.temp"}},{score:{name:"#ho",objective:"tnttag.temp"}},"s"]
execute if entity @s[team=] run title @s subtitle [{text:"",color:"white"},{score:{name:"#sec",objective:"tnttag.temp"}},".",{score:{name:"#ht",objective:"tnttag.temp"}},{score:{name:"#ho",objective:"tnttag.temp"}},"s"]
title @s title ""
