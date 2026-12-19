# ============================================================
# tnttag:state/ingame_tag/give_tnt
# Called by: state/ingame_tag/tick
# Executor:  A tnttag.pending_tnt marker whose delay is up
#
# Gives the TNT to a random living player holding nothing,
# plus +2.0 s of fuse (may go past 10.0 s), preferring players
# who have stood still lately: try tnttag.moved ..500, then ..1500, then ..3000, then anyone.
# Nobody to give it to? The marker stays and retries next tick.
# ============================================================

tag @a remove tnttag.candidate
tag @a remove tnttag.chosen
tag @a[tag=!admin,gamemode=adventure,team=] add tnttag.candidate

execute unless entity @a[tag=tnttag.chosen] run tag @r[tag=tnttag.candidate,scores={tnttag.moved=..500}] add tnttag.chosen
execute unless entity @a[tag=tnttag.chosen] run tag @r[tag=tnttag.candidate,scores={tnttag.moved=..1500}] add tnttag.chosen
execute unless entity @a[tag=tnttag.chosen] run tag @r[tag=tnttag.candidate,scores={tnttag.moved=..3000}] add tnttag.chosen
execute unless entity @a[tag=tnttag.chosen] run tag @r[tag=tnttag.candidate] add tnttag.chosen
execute unless entity @a[tag=tnttag.chosen] run return fail

team join tnttag.has_tnt @a[tag=tnttag.chosen]
scoreboard players add @a[tag=tnttag.chosen] tnttag.fuse 40
tellraw @a [{text:"💣 ",color:"red"},{selector:"@a[tag=tnttag.chosen]",color:"red"},{text:" got the TNT!",color:"gray"}]
execute as @a[tag=tnttag.chosen] at @s run playsound entity.tnt.primed master @s ~ ~ ~ 1 1
kill @s
