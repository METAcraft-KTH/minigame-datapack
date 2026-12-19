# ============================================================
# qq:death_message
# Called by: qq:on/player/death
# Executor:  Player who died, killer tagged on.attacker
#
# Short kill feed instead of vanilla death messages:
#   KILLER )> VICTIM   (arrow/ray, ")>" struck through)
#   KILLER 🗡 VICTIM   (melee)
#   KILLER 🔱 VICTIM   (trident)
# White for the killer and victim, gray for everyone else.
# ============================================================

# Pick the weapon symbol. Projectile kills are detected by advancement qq:died_to_projectile.
# Tridents only exist in mode 3 (weakness 255 there, so no melee kills).
data modify storage qq:temp weapon set value {text:"🗡"}
execute if entity @s[advancements={qq:died_to_projectile=true}] run data modify storage qq:temp weapon set value {text:")>",strikethrough:true}
execute if entity @s[advancements={qq:died_to_projectile=true}] if score mode qq.config matches 3 run data modify storage qq:temp weapon set value {text:"🔱"}

tag @s add qq.involved
tag @a[tag=on.attacker] add qq.involved
tellraw @a[tag=qq.involved] [{text:"",color:"white"},{selector:"@a[tag=on.attacker]"}," ",{nbt:"weapon",storage:"qq:temp",interpret:true}," ",{selector:"@s"}]
tellraw @a[tag=!qq.involved] [{text:"",color:"gray"},{selector:"@a[tag=on.attacker]"}," ",{nbt:"weapon",storage:"qq:temp",interpret:true}," ",{selector:"@s"}]
tag @a remove qq.involved
