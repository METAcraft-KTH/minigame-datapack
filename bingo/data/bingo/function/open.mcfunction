# ============================================================
# bingo:open
# Called by: bingo:on/gametick, 20 seconds in
# Executor:  Server
# ============================================================

fill 847 107 -11933 853 109 -11927 minecraft:air replace minecraft:iron_bars
gamemode survival @a[tag=bingo.player]
bossbar set bingo:timer max 24000
title @a[tag=bingo.player] times 0 30 10
title @a[tag=bingo.player] title {text:"GO!",color:"green",bold:true}
title @a[tag=bingo.player] subtitle ""
execute as @a[tag=bingo.player] at @s run playsound minecraft:block.iron_door.open master @s ~ ~ ~
