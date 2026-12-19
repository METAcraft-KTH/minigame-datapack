# ============================================================
# sg:chest/init
# Called by: sg:events/place_chest_marker
# Executor:  New chest marker, at itself, rotated as the placer
#
# Marker data: {block, loot} from the egg, facing added here.
# ============================================================

tag @s remove sg.chest.new
tag @s add sg.chest.ready

# snap to the block center and take the placer's yaw
execute align xyz positioned ~0.5 ~ ~0.5 run tp @s ~ ~ ~ ~ 0

# chest front faces the placer (opposite of where they look)
data modify entity @s data.facing set value "south"
execute if entity @s[y_rotation=-45..45] run data modify entity @s data.facing set value "north"
execute if entity @s[y_rotation=45..135] run data modify entity @s data.facing set value "east"
execute if entity @s[y_rotation=-135..-45] run data modify entity @s data.facing set value "west"

execute at @s run summon minecraft:text_display ~ ~1.1 ~ {Tags:["sg.chest_timer"],billboard:"center",background:0,text:""}
execute at @s run function sg:chest/refill
