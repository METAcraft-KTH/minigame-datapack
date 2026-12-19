## Called when a player has qq.in_state undefined (e.g. joined mid-mode)
scoreboard players set @s qq.in_state 1
xp set @s 0 levels
xp set @s 0 points

# go through the normal death -> respawn sequence (gives inventory, spawns after 3s)
scoreboard players set @s qq.time_alive 0
tag @s add qq.dead
function qq:states/ingame/while_dead
