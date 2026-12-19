# ============================================================
# tnttag:state/ingame_tag/give_diamond
# Called by: state/ingame_tag/tick
# Executor:  A tnttag.pending_diamond marker whose delay is up
#
# Gives the diamond block to a random living player holding
# nothing, preferring players who have moved a lot lately: try
# tnttag.moved 3000.., then 1500.., then 500.., then anyone.
# Nobody to give it to? The marker stays and retries next tick.
# ============================================================

tag @a remove tnttag.candidate
tag @a remove tnttag.chosen
tag @a[tag=!admin,gamemode=adventure,team=] add tnttag.candidate

execute unless entity @a[tag=tnttag.chosen] run tag @r[tag=tnttag.candidate,scores={tnttag.moved=3000..}] add tnttag.chosen
execute unless entity @a[tag=tnttag.chosen] run tag @r[tag=tnttag.candidate,scores={tnttag.moved=1500..}] add tnttag.chosen
execute unless entity @a[tag=tnttag.chosen] run tag @r[tag=tnttag.candidate,scores={tnttag.moved=500..}] add tnttag.chosen
execute unless entity @a[tag=tnttag.chosen] run tag @r[tag=tnttag.candidate] add tnttag.chosen
execute unless entity @a[tag=tnttag.chosen] run return fail

team join tnttag.has_diamond @a[tag=tnttag.chosen]
tellraw @a [{text:"💎 ",color:"aqua"},{selector:"@a[tag=tnttag.chosen]",color:"aqua"},{text:" got a diamond block!",color:"gray"}]
execute as @a[tag=tnttag.chosen] at @s run playsound entity.player.levelup master @s ~ ~ ~ 1 1
kill @s
