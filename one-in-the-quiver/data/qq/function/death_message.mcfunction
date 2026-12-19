# ============================================================
# qq:death_message
# Called by: qq:events/killed_by_projectile, qq:events/killed_by_melee
# Executor:  Player who died, at the moment of death
# Input:     storage qq:temp weapon = text component for the weapon symbol
#
# Short kill feed instead of vanilla death messages:
#   KILLER )> VICTIM   (arrow/ray, ")>" struck through)
#   KILLER 🗡 VICTIM   (melee)
#   KILLER 🔱 VICTIM   (trident)
# White for the killer and victim, gray for everyone else.
#
# Runs from an advancement reward instead of qq:on/player/death:
# with immediate_respawn the client can respawn before MAIN's _tick
# sees the death, and the respawned player has no attacker left.
# ============================================================

execute unless score ?superstate main.state matches 3 run return 0

tag @s add qq.involved
execute on attacker run tag @s add qq.killer
tag @a[tag=qq.killer] add qq.involved
tellraw @a[tag=qq.involved] [{text:"",color:"white"},{selector:"@a[tag=qq.killer]"}," ",{nbt:"weapon",storage:"qq:temp",interpret:true}," ",{selector:"@s"}]
tellraw @a[tag=!qq.involved] [{text:"",color:"gray"},{selector:"@a[tag=qq.killer]"}," ",{nbt:"weapon",storage:"qq:temp",interpret:true}," ",{selector:"@s"}]
tag @a remove qq.involved
tag @a remove qq.killer
