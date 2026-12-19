# Remove target block and light block
setblock ~ ~ ~ air
#setblock ~ ~1 ~ air

# hit effects
particle explosion ~ ~ ~ 0 0 0 1 1 force

# Store origin coords
execute store result score .x qq.temp run data get entity @s data.Origin[0] 1
execute store result score .y qq.temp run data get entity @s data.Origin[1] 1
execute store result score .z qq.temp run data get entity @s data.Origin[2] 1


# Randomize X coords
execute store result score .rand qq.temp run random value -10..10
scoreboard players operation .x qq.temp += .rand qq.temp

# Randomize Y coords
execute store result score .rand qq.temp run random value -5..5
scoreboard players operation .y qq.temp += .rand qq.temp

# Randomize Z coords
execute store result score .rand qq.temp run random value -10..10
scoreboard players operation .z qq.temp += .rand qq.temp


# Set position
execute store result entity @s Pos[0] double 1 run scoreboard players get .x qq.temp
execute store result entity @s Pos[1] double 1 run scoreboard players get .y qq.temp
execute store result entity @s Pos[2] double 1 run scoreboard players get .z qq.temp


# Place new target block
execute at @s run setblock ~ ~ ~ target[power=0]
#execute at @s run setblock ~ ~1 ~ light[level=15]