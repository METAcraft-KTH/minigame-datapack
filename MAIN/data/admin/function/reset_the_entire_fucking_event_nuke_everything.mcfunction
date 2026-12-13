scoreboard players reset * main.const
scoreboard players reset * main.death
scoreboard players reset * main.disconnect
scoreboard players reset * main.id
scoreboard players reset * main.iwashere
scoreboard players reset * main.state
scoreboard players reset * main.temp
scoreboard players reset * main.temp.stat

scoreboard objectives remove main.const
scoreboard objectives remove main.death
scoreboard objectives remove main.disconnect
scoreboard objectives remove main.id
scoreboard objectives remove main.iwashere
scoreboard objectives remove main.state
scoreboard objectives remove main.temp
scoreboard objectives remove main.temp.stat
scoreboard objectives remove main.used_cos
scoreboard objectives remove main.team
scoreboard objectives remove main.team_pick
scoreboard objectives remove main.vote
execute as @a run function main:team/clear
tag @a remove main.team_locked

# wip

schedule function main:_load 1t